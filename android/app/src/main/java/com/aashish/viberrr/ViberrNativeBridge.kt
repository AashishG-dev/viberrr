package com.aashish.viberrr

import android.Manifest
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.OpenableColumns
import android.provider.Settings
import android.webkit.JavascriptInterface
import androidx.core.content.ContextCompat
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.io.FileOutputStream
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.Executors
import java.util.concurrent.atomic.AtomicBoolean

class ViberrNativeBridge(
    private val context: Context,
    private val onRequestNotificationPermission: () -> Unit,
    private val onPickLocalAudio: () -> Unit,
    private val onNotifyJsOfflineUpdated: () -> Unit,
    private val onNotifyDownloadProgress: (String) -> Unit
) {
    private val stateExecutor = Executors.newSingleThreadExecutor()
    private val downloadExecutor = Executors.newFixedThreadPool(3)
    private val activeCancels = ConcurrentHashMap<String, AtomicBoolean>()

    private val stateDir = File(context.filesDir, "viberr_state").apply { mkdirs() }
    val offlineDir = File(context.filesDir, "offline_tracks").apply { mkdirs() }
    private val offlineIndexFile = File(offlineDir, "index.json")
    private val pendingIndexFile = File(offlineDir, "pending_downloads.json")

    @JavascriptInterface
    fun updatePlaybackState(jsonStr: String) {
        try {
            val obj = JSONObject(jsonStr)
            val intent = Intent(context, MediaPlaybackService::class.java).apply {
                action = MediaPlaybackService.ACTION_UPDATE
                putExtra("title", obj.optString("title", "Viberrr"))
                putExtra("artist", obj.optString("artist", "Viberrr Radio"))
                putExtra("station", obj.optString("station", ""))
                putExtra("thumbnail", obj.optString("thumbnail", ""))
                putExtra("isPlaying", obj.optBoolean("isPlaying", false))
                putExtra("isLoading", obj.optBoolean("isLoading", false))
                putExtra("duration", obj.optLong("duration", 0L))
                putExtra("position", obj.optLong("position", 0L))
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        } catch (_: Exception) {}
    }

    @JavascriptInterface
    fun updatePlaybackPosition(jsonStr: String) {
        try {
            val obj = JSONObject(jsonStr)
            val intent = Intent(context, MediaPlaybackService::class.java).apply {
                action = MediaPlaybackService.ACTION_POSITION
                putExtra("isPlaying", obj.optBoolean("isPlaying", false))
                putExtra("isLoading", obj.optBoolean("isLoading", false))
                putExtra("duration", obj.optLong("duration", 0L))
                putExtra("position", obj.optLong("position", 0L))
            }
            context.startService(intent)
        } catch (_: Exception) {}
    }

    @JavascriptInterface
    fun notifyEvent(title: String, body: String) {
        MediaPlaybackService.showEventNotification(context, title, body)
    }

    @JavascriptInterface
    fun saveAppData(key: String, jsonString: String) {
        stateExecutor.execute {
            try {
                val safeKey = key.replace(Regex("[^a-zA-Z0-9_-]"), "_")
                File(stateDir, "$safeKey.json").writeText(jsonString)
            } catch (_: Exception) {}
        }
    }

    @JavascriptInterface
    fun loadAppData(key: String): String {
        return try {
            val safeKey = key.replace(Regex("[^a-zA-Z0-9_-]"), "_")
            val file = File(stateDir, "$safeKey.json")
            if (file.exists()) file.readText() else ""
        } catch (_: Exception) {
            ""
        }
    }

    private fun emitProgress(
        id: String,
        title: String,
        artist: String,
        thumbnail: String,
        progress: Int,
        loadedBytes: Long,
        totalBytes: Long,
        status: String,
        error: String? = null
    ) {
        val obj = JSONObject().apply {
            put("id", id)
            put("title", title)
            put("artist", artist)
            put("thumbnail", thumbnail)
            put("progress", progress)
            put("loadedBytes", loadedBytes)
            put("totalBytes", totalBytes)
            put("status", status)
            if (error != null) put("error", error)
        }
        onNotifyDownloadProgress(obj.toString())
    }

    private fun openWithRedirects(urlStr: String): HttpURLConnection {
        var currentUrl = urlStr
        var redirects = 0
        while (redirects < 5) {
            val conn = (URL(currentUrl).openConnection() as HttpURLConnection).apply {
                connectTimeout = 15000
                readTimeout = 45000
                instanceFollowRedirects = false
                setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 14) Viberrr/1.0")
                setRequestProperty("Accept", "*/*")
            }
            val code = conn.responseCode
            if (code in listOf(301, 302, 303, 307, 308)) {
                val location = conn.getHeaderField("Location")
                conn.disconnect()
                if (location.isNullOrBlank()) throw IllegalStateException("Empty redirect")
                currentUrl = URL(URL(currentUrl), location).toString()
                redirects++
            } else {
                return conn
            }
        }
        throw IllegalStateException("Too many redirects")
    }

    @JavascriptInterface
    fun downloadTrack(trackJson: String): Boolean {
        return try {
            val obj = JSONObject(trackJson)
            val rawId = obj.optString("id", "dl_${System.currentTimeMillis()}")
            val safeId = rawId.replace(Regex("[^a-zA-Z0-9_-]"), "_")
            val urlStr = obj.optString("url", "")
            if (!urlStr.startsWith("http")) return false

            val title = obj.optString("title", "Untitled")
            val artist = obj.optString("artist", "Viberrr")
            val thumbnail = obj.optString("thumbnail", "")
            val duration = obj.optInt("duration", 210)
            val notifId = (safeId.hashCode() and 0x7fffffff) % 4000 + 3000

            val cancelFlag = AtomicBoolean(false)
            activeCancels[rawId] = cancelFlag
            upsertPendingDownload(obj.apply {
                put("id", rawId)
                put("title", title)
                put("artist", artist)
                put("thumbnail", thumbnail)
                put("duration", duration)
                put("url", urlStr)
            })

            emitProgress(rawId, title, artist, thumbnail, 0, 0L, 0L, "downloading")
            MediaPlaybackService.showDownloadProgressNotification(context, notifId, title, 0, true)

            downloadExecutor.execute {
                val partFile = File(offlineDir, "$safeId.mp3.part")
                val outFile = File(offlineDir, "$safeId.mp3")
                var loadedBytes = if (partFile.exists()) partFile.length() else 0L
                var totalBytes = 0L
                var lastPct = -1
                var lastReportedBytes = loadedBytes
                var completed = false
                var lastError: String? = null

                try {
                    for (attempt in 0 until 4) {
                        if (cancelFlag.get()) throw InterruptedException("Cancelled")
                        if (attempt > 0) {
                            val backoff = when (attempt) {
                                1 -> 600L
                                2 -> 1500L
                                else -> 3000L
                            }
                            Thread.sleep(backoff)
                        }

                        var conn: HttpURLConnection? = null
                        try {
                            conn = openWithRedirects(urlStr).apply {
                                if (loadedBytes > 0L) {
                                    setRequestProperty("Range", "bytes=$loadedBytes-")
                                }
                            }
                            val code = conn.responseCode
                            if (code == 416) {
                                completed = true
                                break
                            }
                            if (code !in 200..299) {
                                lastError = "HTTP $code"
                                if (code in 400..499 && code != 429) break
                                continue
                            }

                            val isPartial = code == 206
                            val contentLen = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                                conn.contentLengthLong.coerceAtLeast(0L)
                            } else {
                                conn.contentLength.toLong().coerceAtLeast(0L)
                            }

                            if (!isPartial) {
                                loadedBytes = 0L
                                totalBytes = contentLen
                            } else if (totalBytes == 0L) {
                                totalBytes = loadedBytes + contentLen
                            }

                            val buffer = ByteArray(16 * 1024)
                            conn.inputStream.use { input ->
                                FileOutputStream(partFile, isPartial && loadedBytes > 0L).use { output ->
                                    while (true) {
                                        if (cancelFlag.get()) throw InterruptedException("Cancelled")
                                        val read = input.read(buffer)
                                        if (read == -1) break
                                        output.write(buffer, 0, read)
                                        loadedBytes += read

                                        val pct = if (totalBytes > 0L) {
                                            ((loadedBytes * 100L) / totalBytes).toInt().coerceIn(0, 99)
                                        } else {
                                            50
                                        }
                                        if (pct > lastPct || loadedBytes - lastReportedBytes >= 65536L) {
                                            lastPct = pct
                                            lastReportedBytes = loadedBytes
                                            emitProgress(
                                                rawId,
                                                title,
                                                artist,
                                                thumbnail,
                                                pct,
                                                loadedBytes,
                                                totalBytes,
                                                "downloading"
                                            )
                                            MediaPlaybackService.showDownloadProgressNotification(
                                                context,
                                                notifId,
                                                title,
                                                pct,
                                                totalBytes <= 0L
                                            )
                                        }
                                    }
                                    output.flush()
                                }
                            }
                            completed = true
                            break
                        } catch (e: InterruptedException) {
                            throw e
                        } catch (e: Exception) {
                            lastError = e.message ?: "Connection interrupted"
                        } finally {
                            conn?.disconnect()
                        }
                    }

                    if (!completed) {
                        throw IllegalStateException(lastError ?: "Download interrupted")
                    }

                    if (outFile.exists()) outFile.delete()
                    if (!partFile.renameTo(outFile)) {
                        partFile.copyTo(outFile, overwrite = true)
                        partFile.delete()
                    }

                    upsertOfflineIndex(
                        JSONObject().apply {
                            put("id", rawId)
                            put("file", "$safeId.mp3")
                            put("title", title)
                            put("artist", artist)
                            put("thumbnail", thumbnail)
                            put("duration", duration)
                            put("sizeBytes", outFile.length())
                            put("isLocalFile", false)
                            put("folder", "Downloads")
                            put("downloadedAt", System.currentTimeMillis())
                            put("url", "https://appassets.androidplatform.net/offline/$safeId.mp3")
                        }
                    )

                    MediaPlaybackService.cancelNotification(context, notifId)
                    removePendingDownload(rawId)
                    MediaPlaybackService.showEventNotification(
                        context,
                        "Offline Ready",
                        "$title — $artist"
                    )
                    emitProgress(rawId, title, artist, thumbnail, 100, outFile.length(), outFile.length(), "completed")
                    onNotifyJsOfflineUpdated()
                } catch (e: InterruptedException) {
                    partFile.delete()
                    removePendingDownload(rawId)
                    MediaPlaybackService.cancelNotification(context, notifId)
                    emitProgress(rawId, title, artist, thumbnail, 0, 0L, 0L, "cancelled")
                } catch (e: Exception) {
                    MediaPlaybackService.cancelNotification(context, notifId)
                    emitProgress(
                        rawId,
                        title,
                        artist,
                        thumbnail,
                        0,
                        loadedBytes,
                        totalBytes,
                        "error",
                        e.message ?: "Download failed"
                    )
                } finally {
                    activeCancels.remove(rawId)
                }
            }
            true
        } catch (_: Exception) {
            false
        }
    }

    @JavascriptInterface
    fun cancelDownload(trackId: String): Boolean {
        removePendingDownload(trackId)
        val flag = activeCancels[trackId]
        if (flag != null) {
            flag.set(true)
            return true
        }
        val safeId = trackId.replace(Regex("[^a-zA-Z0-9_-]"), "_")
        val partFile = File(offlineDir, "$safeId.mp3.part")
        if (partFile.exists()) partFile.delete()
        return true
    }

    @Synchronized
    private fun readPendingDownloadsArray(): JSONArray {
        return try {
            if (pendingIndexFile.exists()) JSONArray(pendingIndexFile.readText()) else JSONArray()
        } catch (_: Exception) {
            JSONArray()
        }
    }

    @Synchronized
    private fun upsertPendingDownload(entry: JSONObject) {
        val arr = readPendingDownloadsArray()
        val next = JSONArray()
        val id = entry.optString("id")
        for (i in 0 until arr.length()) {
            val item = arr.optJSONObject(i) ?: continue
            if (item.optString("id") != id) next.put(item)
        }
        next.put(entry)
        pendingIndexFile.writeText(next.toString())
    }

    @Synchronized
    private fun removePendingDownload(trackId: String) {
        val arr = readPendingDownloadsArray()
        val next = JSONArray()
        for (i in 0 until arr.length()) {
            val item = arr.optJSONObject(i) ?: continue
            if (item.optString("id") != trackId) next.put(item)
        }
        pendingIndexFile.writeText(next.toString())
    }

    @JavascriptInterface
    fun getPendingDownloads(): String {
        val arr = readPendingDownloadsArray()
        val out = JSONArray()
        for (i in 0 until arr.length()) {
            val item = arr.optJSONObject(i) ?: continue
            val rawId = item.optString("id")
            val safeId = rawId.replace(Regex("[^a-zA-Z0-9_-]"), "_")
            val partFile = File(offlineDir, "$safeId.mp3.part")
            val loaded = if (partFile.exists()) partFile.length() else 0L
            item.put("loadedBytes", loaded)
            out.put(item)
        }
        return out.toString()
    }

    @JavascriptInterface
    fun resumePendingDownloads() {
        val arr = readPendingDownloadsArray()
        for (i in 0 until arr.length()) {
            val item = arr.optJSONObject(i) ?: continue
            val id = item.optString("id")
            if (id.isNotEmpty() && !activeCancels.containsKey(id)) {
                downloadTrack(item.toString())
            }
        }
    }

    fun importLocalUri(uri: Uri) {
        downloadExecutor.execute {
            try {
                var displayName = "Local Track.mp3"
                context.contentResolver.query(uri, null, null, null, null)?.use { cursor ->
                    val nameIdx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                    if (cursor.moveToFirst() && nameIdx >= 0) {
                        displayName = cursor.getString(nameIdx) ?: displayName
                    }
                }
                val cleanName = displayName.substringBeforeLast('.').replace('_', ' ').trim()
                val safeId = "local_${displayName.replace(Regex("[^a-zA-Z0-9_-]"), "_")}_${System.currentTimeMillis()}"
                val ext = displayName.substringAfterLast('.', "mp3").lowercase()
                val fileName = "$safeId.$ext"
                val outFile = File(offlineDir, fileName)

                context.contentResolver.openInputStream(uri)?.use { input ->
                    outFile.outputStream().use { output -> input.copyTo(output) }
                }

                val parts = cleanName.split(" - ", limit = 2)
                val artist = if (parts.size == 2) parts[0].trim() else "Local File"
                val title = if (parts.size == 2) parts[1].trim() else cleanName

                upsertOfflineIndex(
                    JSONObject().apply {
                        put("id", safeId)
                        put("file", fileName)
                        put("title", title)
                        put("artist", artist)
                        put("thumbnail", "")
                        put("duration", 210)
                        put("sizeBytes", outFile.length())
                        put("isLocalFile", true)
                        put("folder", "Local Files")
                        put("downloadedAt", System.currentTimeMillis())
                        put("url", "https://appassets.androidplatform.net/offline/$fileName")
                    }
                )
                onNotifyJsOfflineUpdated()
            } catch (_: Exception) {}
        }
    }

    @Synchronized
    private fun upsertOfflineIndex(entry: JSONObject) {
        val arr = readOfflineIndexArray()
        val next = JSONArray()
        val id = entry.optString("id")
        for (i in 0 until arr.length()) {
            val item = arr.optJSONObject(i) ?: continue
            if (item.optString("id") != id) next.put(item)
        }
        next.put(entry)
        offlineIndexFile.writeText(next.toString())
    }

    @Synchronized
    private fun readOfflineIndexArray(): JSONArray {
        return try {
            if (!offlineIndexFile.exists()) return JSONArray()
            val raw = JSONArray(offlineIndexFile.readText())
            val valid = JSONArray()
            for (i in 0 until raw.length()) {
                val item = raw.optJSONObject(i) ?: continue
                val fileName = item.optString("file")
                if (fileName.isNotEmpty() && File(offlineDir, fileName).exists()) {
                    valid.put(item)
                }
            }
            valid
        } catch (_: Exception) {
            JSONArray()
        }
    }

    @JavascriptInterface
    fun getOfflineTracks(): String = readOfflineIndexArray().toString()

    @JavascriptInterface
    fun deleteOfflineTrack(trackId: String): Boolean {
        return synchronized(this) {
            try {
                val arr = readOfflineIndexArray()
                val next = JSONArray()
                for (i in 0 until arr.length()) {
                    val item = arr.optJSONObject(i) ?: continue
                    if (item.optString("id") == trackId) {
                        val file = item.optString("file")
                        if (file.isNotEmpty()) File(offlineDir, file).delete()
                    } else {
                        next.put(item)
                    }
                }
                offlineIndexFile.writeText(next.toString())
                onNotifyJsOfflineUpdated()
                true
            } catch (_: Exception) {
                false
            }
        }
    }

    @JavascriptInterface
    fun clearOfflineTracks(): Boolean {
        return synchronized(this) {
            try {
                offlineDir.listFiles()?.forEach { file ->
                    if (file.name != "index.json") {
                        file.delete()
                    }
                }
                offlineIndexFile.writeText("[]")
                onNotifyJsOfflineUpdated()
                true
            } catch (_: Exception) {
                false
            }
        }
    }

    @JavascriptInterface
    fun pickLocalAudioFiles() {
        onPickLocalAudio()
    }

    @JavascriptInterface
    fun isBatteryOptimizationIgnored(): Boolean {
        val pm = context.getSystemService(Context.POWER_SERVICE) as PowerManager
        return pm.isIgnoringBatteryOptimizations(context.packageName)
    }

    @JavascriptInterface
    fun requestIgnoreBatteryOptimization() {
        try {
            val intent = Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS).apply {
                data = Uri.parse("package:${context.packageName}")
                flags = Intent.FLAG_ACTIVITY_NEW_TASK
            }
            context.startActivity(intent)
        } catch (_: Exception) {}
    }

    @JavascriptInterface
    fun hasNotificationPermission(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            ContextCompat.checkSelfPermission(
                context,
                Manifest.permission.POST_NOTIFICATIONS
            ) == PackageManager.PERMISSION_GRANTED
        } else {
            true
        }
    }

    @JavascriptInterface
    fun requestNotificationPermission() {
        onRequestNotificationPermission()
    }
}
