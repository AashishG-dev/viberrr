use serde::{Deserialize, Serialize};
use std::collections::HashMap;
use std::fs;
use std::io::Write;
use std::path::PathBuf;
use std::sync::atomic::{AtomicBool, Ordering};
use std::sync::{Arc, Mutex};
use std::time::{Duration, SystemTime, UNIX_EPOCH};
use tauri::{AppHandle, Manager};

struct DownloadManagerState {
    active_cancels: Mutex<HashMap<String, Arc<AtomicBool>>>,
}

#[derive(Debug, Deserialize)]
struct DownloadTrackPayload {
    id: Option<String>,
    url: String,
    title: Option<String>,
    artist: Option<String>,
    thumbnail: Option<String>,
    duration: Option<u64>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
struct OfflineTrackRecord {
    id: String,
    file: String,
    title: String,
    artist: String,
    thumbnail: String,
    duration: u64,
    size_bytes: u64,
    is_local_file: bool,
    folder: String,
    downloaded_at: u64,
}

#[derive(Debug, Serialize)]
#[serde(rename_all = "camelCase")]
struct DownloadProgressPayload {
    id: String,
    title: String,
    artist: String,
    thumbnail: String,
    progress: u8,
    loaded_bytes: u64,
    total_bytes: u64,
    status: String,
    error: Option<String>,
}

fn sanitize_id(raw: &str) -> String {
    let cleaned: String = raw
        .chars()
        .map(|c| {
            if c.is_ascii_alphanumeric() || c == '_' || c == '-' {
                c
            } else {
                '_'
            }
        })
        .collect();
    if cleaned.is_empty() {
        format!("dl_{}", now_millis())
    } else {
        cleaned
    }
}

fn now_millis() -> u64 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map(|d| d.as_millis() as u64)
        .unwrap_or(0)
}

fn get_offline_dir(app: &AppHandle) -> Result<PathBuf, String> {
    let base = app
        .path()
        .app_data_dir()
        .map_err(|e| format!("Failed resolving app data dir: {e}"))?;
    let dir = base.join("offline_tracks");
    fs::create_dir_all(&dir).map_err(|e| format!("Failed creating offline_tracks dir: {e}"))?;
    Ok(dir)
}

fn read_index(dir: &PathBuf) -> Vec<OfflineTrackRecord> {
    let index_path = dir.join("index.json");
    if let Ok(raw) = fs::read_to_string(index_path) {
        if let Ok(records) = serde_json::from_str::<Vec<OfflineTrackRecord>>(&raw) {
            return records;
        }
    }
    Vec::new()
}

fn write_index(dir: &PathBuf, records: &[OfflineTrackRecord]) -> Result<(), String> {
    let index_path = dir.join("index.json");
    let raw = serde_json::to_string_pretty(records)
        .map_err(|e| format!("Failed serializing index: {e}"))?;
    fs::write(index_path, raw).map_err(|e| format!("Failed writing index: {e}"))
}

fn emit_progress(app: &AppHandle, payload: &DownloadProgressPayload) {
    if let Some(win) = app.get_webview_window("main") {
        if let Ok(json) = serde_json::to_string(payload) {
            let script = format!(
                "window.__viberrDownloadProgress && window.__viberrDownloadProgress({});",
                json
            );
            let _ = win.eval(&script);
        }
    }
}

fn validate_audio_url(url: &str) -> Result<reqwest::Url, String> {
    let parsed = reqwest::Url::parse(url).map_err(|_| "Invalid audio URL".to_string())?;
    if parsed.scheme() != "https" && parsed.scheme() != "http" {
        return Err("Unsupported URL scheme".to_string());
    }
    if let Some(host) = parsed.host_str() {
        let lower = host.to_lowercase();
        if lower == "localhost"
            || lower == "127.0.0.1"
            || lower == "0.0.0.0"
            || lower == "::1"
            || lower.starts_with("10.")
            || lower.starts_with("192.168.")
            || lower.starts_with("169.254.")
        {
            return Err("Blocked private network host".to_string());
        }
    }
    Ok(parsed)
}

#[tauri::command]
async fn download_audio_track(
    app: AppHandle,
    state: tauri::State<'_, DownloadManagerState>,
    track_json: String,
) -> Result<String, String> {
    let payload: DownloadTrackPayload =
        serde_json::from_str(&track_json).map_err(|e| format!("Invalid track payload: {e}"))?;
    let parsed = validate_audio_url(&payload.url)?;

    let raw_id = payload
        .id
        .unwrap_or_else(|| format!("dl_{}", now_millis()));
    let safe_id = sanitize_id(&raw_id);
    let title = payload.title.unwrap_or_else(|| "Untitled".to_string());
    let artist = payload.artist.unwrap_or_else(|| "Viberrr".to_string());
    let thumbnail = payload.thumbnail.unwrap_or_default();
    let duration = payload.duration.unwrap_or(210);

    let offline_dir = get_offline_dir(&app)?;
    let part_path = offline_dir.join(format!("{safe_id}.mp3.part"));
    let final_name = format!("{safe_id}.mp3");
    let final_path = offline_dir.join(&final_name);

    let cancel_flag = Arc::new(AtomicBool::new(false));
    {
        let mut map = state
            .active_cancels
            .lock()
            .map_err(|_| "Lock poisoned".to_string())?;
        map.insert(raw_id.clone(), cancel_flag.clone());
    }

    emit_progress(
        &app,
        &DownloadProgressPayload {
            id: raw_id.clone(),
            title: title.clone(),
            artist: artist.clone(),
            thumbnail: thumbnail.clone(),
            progress: 0,
            loaded_bytes: 0,
            total_bytes: 0,
            status: "downloading".to_string(),
            error: None,
        },
    );

    let client = reqwest::Client::builder()
        .user_agent("Mozilla/5.0 (Windows NT 10.0; Win64; x64) Viberrr/1.0")
        .connect_timeout(Duration::from_secs(20))
        .read_timeout(Duration::from_secs(60))
        .build()
        .map_err(|e| format!("HTTP client error: {e}"))?;

    let mut loaded_bytes: u64 = fs::metadata(&part_path).map(|m| m.len()).unwrap_or(0);
    let mut total_bytes: u64 = 0;
    let mut last_reported_pct: i16 = -1;
    let mut last_reported_bytes: u64 = loaded_bytes;
    let mut last_error: Option<String> = None;
    let mut completed = false;

    for attempt in 0..4 {
        if cancel_flag.load(Ordering::Relaxed) {
            let _ = fs::remove_file(&part_path);
            if let Ok(mut map) = state.active_cancels.lock() {
                map.remove(&raw_id);
            }
            emit_progress(
                &app,
                &DownloadProgressPayload {
                    id: raw_id,
                    title,
                    artist,
                    thumbnail,
                    progress: 0,
                    loaded_bytes,
                    total_bytes,
                    status: "cancelled".to_string(),
                    error: None,
                },
            );
            return Err("Download cancelled".to_string());
        }

        if attempt > 0 {
            let backoff_ms = match attempt {
                1 => 600,
                2 => 1500,
                _ => 3000,
            };
            std::thread::sleep(Duration::from_millis(backoff_ms));
        }

        let mut req = client.get(parsed.clone());
        if loaded_bytes > 0 {
            req = req.header(reqwest::header::RANGE, format!("bytes={loaded_bytes}-"));
        }

        let mut response = match req.send().await {
            Ok(res) => res,
            Err(e) => {
                last_error = Some(format!("Connection interrupted: {e}"));
                continue;
            }
        };

        let status = response.status();
        if status == reqwest::StatusCode::RANGE_NOT_SATISFIABLE {
            // File may already be complete on disk
            completed = true;
            break;
        }
        if !status.is_success() {
            last_error = Some(format!("HTTP {status}"));
            if status.is_client_error() && status != reqwest::StatusCode::TOO_MANY_REQUESTS {
                break;
            }
            continue;
        }

        let is_partial = status == reqwest::StatusCode::PARTIAL_CONTENT;
        if !is_partial {
            loaded_bytes = 0;
            total_bytes = response.content_length().unwrap_or(0);
        } else if total_bytes == 0 {
            total_bytes = loaded_bytes + response.content_length().unwrap_or(0);
        }

        let mut file = if is_partial && loaded_bytes > 0 {
            fs::OpenOptions::new()
                .create(true)
                .append(true)
                .open(&part_path)
                .map_err(|e| format!("File open failed: {e}"))?
        } else {
            fs::File::create(&part_path).map_err(|e| format!("File create failed: {e}"))?
        };

        let mut stream_err: Option<String> = None;
        loop {
            if cancel_flag.load(Ordering::Relaxed) {
                drop(file);
                let _ = fs::remove_file(&part_path);
                if let Ok(mut map) = state.active_cancels.lock() {
                    map.remove(&raw_id);
                }
                emit_progress(
                    &app,
                    &DownloadProgressPayload {
                        id: raw_id,
                        title,
                        artist,
                        thumbnail,
                        progress: 0,
                        loaded_bytes,
                        total_bytes,
                        status: "cancelled".to_string(),
                        error: None,
                    },
                );
                return Err("Download cancelled".to_string());
            }

            match response.chunk().await {
                Ok(Some(chunk)) => {
                    if let Err(e) = file.write_all(&chunk) {
                        stream_err = Some(format!("Disk write error: {e}"));
                        break;
                    }
                    loaded_bytes += chunk.len() as u64;
                    let pct: u8 = if total_bytes > 0 {
                        ((loaded_bytes.saturating_mul(100)) / total_bytes).min(99) as u8
                    } else {
                        50
                    };
                    if (pct as i16) > last_reported_pct
                        || loaded_bytes.saturating_sub(last_reported_bytes) >= 65536
                    {
                        last_reported_pct = pct as i16;
                        last_reported_bytes = loaded_bytes;
                        emit_progress(
                            &app,
                            &DownloadProgressPayload {
                                id: raw_id.clone(),
                                title: title.clone(),
                                artist: artist.clone(),
                                thumbnail: thumbnail.clone(),
                                progress: pct,
                                loaded_bytes,
                                total_bytes,
                                status: "downloading".to_string(),
                                error: None,
                            },
                        );
                    }
                }
                Ok(None) => {
                    completed = true;
                    break;
                }
                Err(e) => {
                    stream_err = Some(format!("Connection interrupted: {e}"));
                    break;
                }
            }
        }

        let _ = file.flush();
        if completed {
            break;
        }
        if let Some(err) = stream_err {
            last_error = Some(err);
        }
    }

    if !completed {
        if let Ok(mut map) = state.active_cancels.lock() {
            map.remove(&raw_id);
        }
        let err_msg = last_error.unwrap_or_else(|| "Download interrupted".to_string());
        emit_progress(
            &app,
            &DownloadProgressPayload {
                id: raw_id,
                title,
                artist,
                thumbnail,
                progress: 0,
                loaded_bytes,
                total_bytes,
                status: "error".to_string(),
                error: Some(err_msg.clone()),
            },
        );
        return Err(err_msg);
    }

    if final_path.exists() {
        let _ = fs::remove_file(&final_path);
    }
    fs::rename(&part_path, &final_path).map_err(|e| format!("Failed finalizing file: {e}"))?;

    if let Ok(mut map) = state.active_cancels.lock() {
        map.remove(&raw_id);
    }

    let record = OfflineTrackRecord {
        id: raw_id.clone(),
        file: final_name,
        title: title.clone(),
        artist: artist.clone(),
        thumbnail: thumbnail.clone(),
        duration,
        size_bytes: loaded_bytes,
        is_local_file: false,
        folder: "Downloads".to_string(),
        downloaded_at: now_millis(),
    };

    let mut records = read_index(&offline_dir);
    records.retain(|r| r.id != raw_id);
    records.push(record.clone());
    write_index(&offline_dir, &records)?;

    emit_progress(
        &app,
        &DownloadProgressPayload {
            id: raw_id,
            title,
            artist,
            thumbnail,
            progress: 100,
            loaded_bytes,
            total_bytes: loaded_bytes,
            status: "completed".to_string(),
            error: None,
        },
    );

    serde_json::to_string(&record).map_err(|e| format!("Serialize error: {e}"))
}

#[tauri::command]
fn cancel_audio_download(
    state: tauri::State<'_, DownloadManagerState>,
    track_id: String,
) -> bool {
    if let Ok(map) = state.active_cancels.lock() {
        if let Some(flag) = map.get(&track_id) {
            flag.store(true, Ordering::Relaxed);
            return true;
        }
    }
    false
}

#[tauri::command]
fn get_desktop_offline_tracks(app: AppHandle) -> Result<String, String> {
    let dir = get_offline_dir(&app)?;
    let records: Vec<OfflineTrackRecord> = read_index(&dir)
        .into_iter()
        .filter(|r| dir.join(&r.file).exists())
        .collect();
    serde_json::to_string(&records).map_err(|e| format!("Serialize error: {e}"))
}

#[tauri::command]
fn read_desktop_offline_track(
    app: AppHandle,
    track_id: String,
) -> Result<tauri::ipc::Response, String> {
    let dir = get_offline_dir(&app)?;
    let records = read_index(&dir);
    let found = records
        .into_iter()
        .find(|r| r.id == track_id)
        .ok_or_else(|| "Track not found in offline storage".to_string())?;
    let path = dir.join(&found.file);
    let bytes = fs::read(path).map_err(|e| format!("Failed reading audio file: {e}"))?;
    Ok(tauri::ipc::Response::new(bytes))
}

#[tauri::command]
fn delete_desktop_offline_track(app: AppHandle, track_id: String) -> Result<bool, String> {
    let dir = get_offline_dir(&app)?;
    let mut records = read_index(&dir);
    let mut removed = false;
    records.retain(|r| {
        if r.id == track_id {
            let _ = fs::remove_file(dir.join(&r.file));
            removed = true;
            false
        } else {
            true
        }
    });
    write_index(&dir, &records)?;
    Ok(removed)
}

#[tauri::command]
fn clear_desktop_offline_tracks(app: AppHandle) -> Result<bool, String> {
    let dir = get_offline_dir(&app)?;
    let records = read_index(&dir);
    for r in records {
        let _ = fs::remove_file(dir.join(&r.file));
    }
    write_index(&dir, &[])?;
    Ok(true)
}

#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    tauri::Builder::default()
        .setup(|app| {
            // Clear any legacy WebView2 Service Worker / HTTP cache from older builds
            // so stale cached index.html never causes a black screen (preserves localStorage & IndexedDB).
            if let Ok(local_data) = app.path().app_local_data_dir() {
                let default_profile = local_data.join("EBWebView").join("Default");
                let _ = fs::remove_dir_all(default_profile.join("Service Worker"));
                let _ = fs::remove_dir_all(default_profile.join("Cache"));
            }
            Ok(())
        })
        .manage(DownloadManagerState {
            active_cancels: Mutex::new(HashMap::new()),
        })
        .invoke_handler(tauri::generate_handler![
            download_audio_track,
            cancel_audio_download,
            get_desktop_offline_tracks,
            read_desktop_offline_track,
            delete_desktop_offline_track,
            clear_desktop_offline_tracks
        ])
        .run(tauri::generate_context!())
        .expect("error while running Viberrr");
}
