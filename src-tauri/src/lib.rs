#[tauri::command]
async fn download_audio_bytes(url: String) -> Result<Vec<u8>, String> {
    let parsed = reqwest::Url::parse(&url).map_err(|_| "Invalid URL".to_string())?;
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

    let response = reqwest::get(parsed)
        .await
        .map_err(|e| format!("Download request failed: {e}"))?;
    if !response.status().is_success() {
        return Err(format!("HTTP {}", response.status()));
    }
    let bytes = response
        .bytes()
        .await
        .map_err(|e| format!("Failed reading audio stream: {e}"))?;
    Ok(bytes.to_vec())
}

#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    tauri::Builder::default()
        .invoke_handler(tauri::generate_handler![download_audio_bytes])
        .run(tauri::generate_context!())
        .expect("error while running Viberrr");
}
