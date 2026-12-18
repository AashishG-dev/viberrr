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
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.Executors

class ViberrNativeBridge(
    private val context: Context,
    private val onRequestNotificationPermission: () -> Unit,
    private val onPickLocalAudio: () -> Unit,
    private val onNotifyJsOfflineUpdated: () -> Unit
) {
    private val executor = Executors.newSingleThreadExecutor()
    private val stateDir = File(context.filesDir, "viberr_state").apply { mkdirs() }
    val offlineDir = File(context.filesDir, "offline_tracks").apply { mkdirs() }
    private val offlineIndexFile = File(offlineDir, "index.json")

    @JavascriptInterface
    fun updatePlaybackState(jsonStr: String) {
        try {
            val obj = JSONObject(jsonStr)
            val intent = Intent(context, MediaPlaybackService::class.java).apply {
                action = MediaPlaybackService.ACTION_UPDATE
                putExtra("title", obj.optString("title", "Viberrr"))
                putExtra("artist", obj.optString("artist", "Viberrr Radio"))
                putExtra("station", obj.optString("station", ""))
                putExtra("isPlaying", obj.optBoolean("isPlaying", false))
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
    fun notifyEvent(title: String, body: String) {
        MediaPlaybackService.showEventNotification(context, title, body)
    }

    @JavascriptInterface
    fun saveAppData(key: String, jsonString: String) {
        executor.execute {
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

            executor.execute {
                try {
                    val conn = (URL(urlStr).openConnection() as HttpURLConnection).apply {
                        connectTimeout = 15000
                        readTimeout = 30000
                        instanceFollowRedirects = true
                    }
                    if (conn.responseCode in 200..299) {
                        val outFile = File(offlineDir, "$safeId.mp3")
                        conn.inputStream.use { input ->
                            outFile.outputStream().use { output ->
                                input.copyTo(output)
                            }
                        }
                        upsertOfflineIndex(
                            JSONObject().apply {
                                put("id", rawId)
                                put("file", "$safeId.mp3")
                                put("title", title)
                                put("artist", artist)
                                put("thumbnail", obj.optString("thumbnail", ""))
                                put("duration", obj.optInt("duration", 210))
                                put("sizeBytes", outFile.length())
                                put("isLocalFile", false)
                                put("folder", "Downloads")
                                put("downloadedAt", System.currentTimeMillis())
                                put("url", "https://appassets.androidplatform.net/offline/$safeId.mp3")
                            }
                        )
                        MediaPlaybackService.showEventNotification(
                            context,
                            "Downloaded",
                            "$title — $artist"
                        )
                        onNotifyJsOfflineUpdated()
                    }
                    conn.disconnect()
                } catch (_: Exception) {}
            }
            true
        } catch (_: Exception) {
            false
        }
    }

    fun importLocalUri(uri: Uri) {
        executor.execute {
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
            if (offlineIndexFile.exists()) JSONArray(offlineIndexFile.readText()) else JSONArray()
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
