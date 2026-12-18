package com.aashish.viberrr

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.net.wifi.WifiManager
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.PowerManager
import android.support.v4.media.MediaMetadataCompat
import android.support.v4.media.session.MediaSessionCompat
import android.support.v4.media.session.PlaybackStateCompat
import androidx.core.app.NotificationCompat
import androidx.media.app.NotificationCompat.MediaStyle
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.Executors

class MediaPlaybackService : Service() {

    companion object {
        const val CHANNEL_MEDIA = "viberr_media_playback"
        const val CHANNEL_EVENTS = "viberr_events"
        const val CHANNEL_DOWNLOADS = "viberr_downloads"
        const val NOTIFICATION_ID = 1001

        const val ACTION_PLAY = "com.aashish.viberrr.ACTION_PLAY"
        const val ACTION_PAUSE = "com.aashish.viberrr.ACTION_PAUSE"
        const val ACTION_TOGGLE = "com.aashish.viberrr.ACTION_TOGGLE"
        const val ACTION_NEXT = "com.aashish.viberrr.ACTION_NEXT"
        const val ACTION_PREV = "com.aashish.viberrr.ACTION_PREV"
        const val ACTION_STOP = "com.aashish.viberrr.ACTION_STOP"
        const val ACTION_UPDATE = "com.aashish.viberrr.ACTION_UPDATE"

        @Volatile
        var isCurrentlyPlaying: Boolean = false

        @Volatile
        var hasActiveSession: Boolean = false

        var onMediaAction: ((String, Long?) -> Unit)? = null

        fun ensureChannels(context: Context) {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
                val mediaChannel = NotificationChannel(
                    CHANNEL_MEDIA,
                    "Media Playback",
                    NotificationManager.IMPORTANCE_LOW
                ).apply {
                    description = "Ongoing playback controls and lockscreen media"
                    setShowBadge(false)
                    lockscreenVisibility = Notification.VISIBILITY_PUBLIC
                }
                val eventsChannel = NotificationChannel(
                    CHANNEL_EVENTS,
                    "Downloads & Alerts",
                    NotificationManager.IMPORTANCE_DEFAULT
                ).apply {
                    description = "Offline download completions and app events"
                }
                val downloadsChannel = NotificationChannel(
                    CHANNEL_DOWNLOADS,
                    "Download Progress",
                    NotificationManager.IMPORTANCE_LOW
                ).apply {
                    description = "Active track download progress"
                    setShowBadge(false)
                }
                nm.createNotificationChannel(mediaChannel)
                nm.createNotificationChannel(eventsChannel)
                nm.createNotificationChannel(downloadsChannel)
            }
        }

        fun showDownloadProgressNotification(
            context: Context,
            notifId: Int,
            title: String,
            progress: Int,
            indeterminate: Boolean
        ) {
            ensureChannels(context)
            val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            val notif = NotificationCompat.Builder(context, CHANNEL_DOWNLOADS)
                .setSmallIcon(R.drawable.ic_stat_viberr)
                .setContentTitle("Downloading $title")
                .setContentText(if (indeterminate) "Fetching audio..." else "$progress%")
                .setProgress(100, progress, indeterminate)
                .setOngoing(true)
                .setOnlyAlertOnce(true)
                .build()
            nm.notify(notifId, notif)
        }

        fun cancelNotification(context: Context, notifId: Int) {
            val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            nm.cancel(notifId)
        }

        fun showEventNotification(context: Context, title: String, body: String) {
            ensureChannels(context)
            val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            val intent = Intent(context, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_SINGLE_TOP
            }
            val pi = PendingIntent.getActivity(
                context,
                0,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            val notif = NotificationCompat.Builder(context, CHANNEL_EVENTS)
                .setSmallIcon(R.drawable.ic_stat_viberr)
                .setContentTitle(title)
                .setContentText(body)
                .setAutoCancel(true)
                .setContentIntent(pi)
                .build()
            nm.notify((System.currentTimeMillis() % 10000).toInt() + 2000, notif)
        }
    }

    private lateinit var mediaSession: MediaSessionCompat
    private lateinit var audioManager: AudioManager
    private val mainHandler = Handler(Looper.getMainLooper())
    private val artworkExecutor = Executors.newSingleThreadExecutor()

    private var wakeLock: PowerManager.WakeLock? = null
    private var wifiLock: WifiManager.WifiLock? = null
    private var focusRequest: AudioFocusRequest? = null

    private var currentTitle = "Viberrr"
    private var currentArtist = "Viberrr Radio"
    private var currentStation = ""
    private var currentThumbnailUrl = ""
    private var currentArtwork: Bitmap? = null
    private var currentDuration = 0L
    private var currentPosition = 0L

    private var lastPostedKey = ""

    private val noisyReceiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            if (intent?.action == AudioManager.ACTION_AUDIO_BECOMING_NOISY && isCurrentlyPlaying) {
                isCurrentlyPlaying = false
                updateMediaSession()
                postMediaNotification(force = true)
                onMediaAction?.invoke("pause", null)
            }
        }
    }

    override fun onCreate() {
        super.onCreate()
        ensureChannels(this)
        audioManager = getSystemService(Context.AUDIO_SERVICE) as AudioManager

        mediaSession = MediaSessionCompat(this, "ViberrrMediaSession").apply {
            setCallback(object : MediaSessionCompat.Callback() {
                override fun onPlay() {
                    isCurrentlyPlaying = true
                    updateMediaSession()
                    postMediaNotification(force = true)
                    onMediaAction?.invoke("play", null)
                }

                override fun onPause() {
                    isCurrentlyPlaying = false
                    updateMediaSession()
                    postMediaNotification(force = true)
                    onMediaAction?.invoke("pause", null)
                }

                override fun onSkipToNext() {
                    onMediaAction?.invoke("next", null)
                }

                override fun onSkipToPrevious() {
                    onMediaAction?.invoke("prev", null)
                }

                override fun onSeekTo(pos: Long) {
                    currentPosition = pos
                    updateMediaSession()
                    onMediaAction?.invoke("seek", pos / 1000L)
                }

                override fun onStop() {
                    isCurrentlyPlaying = false
                    hasActiveSession = false
                    releaseLocks()
                    stopForeground(STOP_FOREGROUND_REMOVE)
                    stopSelf()
                }
            })
            isActive = true
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            registerReceiver(
                noisyReceiver,
                IntentFilter(AudioManager.ACTION_AUDIO_BECOMING_NOISY),
                RECEIVER_NOT_EXPORTED
            )
        } else {
            @Suppress("DEPRECATION")
            registerReceiver(noisyReceiver, IntentFilter(AudioManager.ACTION_AUDIO_BECOMING_NOISY))
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_PLAY -> {
                isCurrentlyPlaying = true
                requestAudioFocus()
                acquireLocks()
                updateMediaSession()
                postMediaNotification(force = true)
                onMediaAction?.invoke("play", null)
            }
            ACTION_PAUSE -> {
                isCurrentlyPlaying = false
                releaseLocks()
                updateMediaSession()
                postMediaNotification(force = true)
                onMediaAction?.invoke("pause", null)
            }
            ACTION_TOGGLE -> {
                val nextPlaying = !isCurrentlyPlaying
                isCurrentlyPlaying = nextPlaying
                if (nextPlaying) {
                    requestAudioFocus()
                    acquireLocks()
                } else {
                    releaseLocks()
                }
                updateMediaSession()
                postMediaNotification(force = true)
                onMediaAction?.invoke("toggle", null)
            }
            ACTION_NEXT -> onMediaAction?.invoke("next", null)
            ACTION_PREV -> onMediaAction?.invoke("prev", null)
            ACTION_STOP -> {
                isCurrentlyPlaying = false
                hasActiveSession = false
                releaseLocks()
                stopForeground(STOP_FOREGROUND_REMOVE)
                stopSelf()
                return START_NOT_STICKY
            }
            ACTION_UPDATE -> {
                hasActiveSession = true
                val newTitle = intent.getStringExtra("title") ?: currentTitle
                val newArtist = intent.getStringExtra("artist") ?: currentArtist
                val newStation = intent.getStringExtra("station") ?: currentStation
                val newThumb = intent.getStringExtra("thumbnail") ?: currentThumbnailUrl
                val newDuration = intent.getLongExtra("duration", currentDuration)
                val newPosition = intent.getLongExtra("position", currentPosition)
                val playing = intent.getBooleanExtra("isPlaying", isCurrentlyPlaying)

                val metadataChanged =
                    newTitle != currentTitle ||
                    newArtist != currentArtist ||
                    newStation != currentStation ||
                    newDuration != currentDuration
                val thumbChanged = newThumb != currentThumbnailUrl && newThumb.startsWith("http")
                val stateChanged = playing != isCurrentlyPlaying

                currentTitle = newTitle
                currentArtist = newArtist
                currentStation = newStation
                currentDuration = newDuration
                currentPosition = newPosition
                isCurrentlyPlaying = playing

                if (playing) {
                    requestAudioFocus()
                    acquireLocks()
                } else {
                    releaseLocks()
                }

                if (thumbChanged) {
                    currentThumbnailUrl = newThumb
                    fetchArtworkAsync(newThumb)
                } else if (newThumb.isEmpty() && currentThumbnailUrl.isNotEmpty()) {
                    currentThumbnailUrl = ""
                    currentArtwork = null
                }

                updateMediaSession(updateMetadata = metadataChanged || thumbChanged || lastPostedKey.isEmpty())

                val key = "$currentTitle|$currentArtist|$currentStation|$isCurrentlyPlaying"
                if (stateChanged || metadataChanged || key != lastPostedKey) {
                    lastPostedKey = key
                    postMediaNotification(force = true)
                }
            }
        }
        return START_STICKY
    }

    private fun fetchArtworkAsync(urlStr: String) {
        artworkExecutor.execute {
            var conn: HttpURLConnection? = null
            try {
                conn = (URL(urlStr).openConnection() as HttpURLConnection).apply {
                    connectTimeout = 8000
                    readTimeout = 8000
                    instanceFollowRedirects = true
                    setRequestProperty("User-Agent", "Mozilla/5.0 Viberrr/1.0")
                }
                if (conn.responseCode in 200..299) {
                    val bytes = conn.inputStream.use { it.readBytes() }
                    val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
                    BitmapFactory.decodeByteArray(bytes, 0, bytes.size, bounds)
                    var sample = 1
                    val maxDim = maxOf(bounds.outWidth, bounds.outHeight)
                    while (maxDim / sample > 512) {
                        sample *= 2
                    }
                    val opts = BitmapFactory.Options().apply { inSampleSize = sample }
                    val bmp = BitmapFactory.decodeByteArray(bytes, 0, bytes.size, opts)
                    if (bmp != null) {
                        mainHandler.post {
                            if (currentThumbnailUrl == urlStr) {
                                currentArtwork = bmp
                                updateMediaSession(updateMetadata = true)
                                postMediaNotification(force = true)
                            }
                        }
                    }
                }
            } catch (_: Exception) {
            } finally {
                conn?.disconnect()
            }
        }
    }

    private fun updateMediaSession(updateMetadata: Boolean = true) {
        val state = if (isCurrentlyPlaying) PlaybackStateCompat.STATE_PLAYING else PlaybackStateCompat.STATE_PAUSED
        val actions = PlaybackStateCompat.ACTION_PLAY or
            PlaybackStateCompat.ACTION_PAUSE or
            PlaybackStateCompat.ACTION_PLAY_PAUSE or
            PlaybackStateCompat.ACTION_SKIP_TO_NEXT or
            PlaybackStateCompat.ACTION_SKIP_TO_PREVIOUS or
            PlaybackStateCompat.ACTION_SEEK_TO

        mediaSession.setPlaybackState(
            PlaybackStateCompat.Builder()
                .setActions(actions)
                .setState(state, currentPosition, if (isCurrentlyPlaying) 1f else 0f)
                .build()
        )

        if (updateMetadata) {
            val meta = MediaMetadataCompat.Builder()
                .putString(MediaMetadataCompat.METADATA_KEY_TITLE, currentTitle)
                .putString(MediaMetadataCompat.METADATA_KEY_ARTIST, currentArtist)
                .putString(MediaMetadataCompat.METADATA_KEY_ALBUM, currentStation.ifEmpty { "Viberrr" })
                .putLong(MediaMetadataCompat.METADATA_KEY_DURATION, currentDuration)
            currentArtwork?.let { bmp ->
                meta.putBitmap(MediaMetadataCompat.METADATA_KEY_ALBUM_ART, bmp)
                meta.putBitmap(MediaMetadataCompat.METADATA_KEY_DISPLAY_ICON, bmp)
            }
            mediaSession.setMetadata(meta.build())
        }
    }

    private fun postMediaNotification(force: Boolean = false) {
        if (!force && lastPostedKey.isEmpty()) return
        val notification = buildNotification(isCurrentlyPlaying)
        startForeground(NOTIFICATION_ID, notification)
    }

    private fun buildNotification(playing: Boolean): Notification {
        val openAppIntent = PendingIntent.getActivity(
            this,
            0,
            Intent(this, MainActivity::class.java).apply { flags = Intent.FLAG_ACTIVITY_SINGLE_TOP },
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        fun serviceAction(action: String, reqCode: Int): PendingIntent {
            val i = Intent(this, MediaPlaybackService::class.java).setAction(action)
            return PendingIntent.getService(
                this,
                reqCode,
                i,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
        }

        val toggleIcon = if (playing) android.R.drawable.ic_media_pause else android.R.drawable.ic_media_play
        val toggleLabel = if (playing) "Pause" else "Play"

        val builder = NotificationCompat.Builder(this, CHANNEL_MEDIA)
            .setSmallIcon(R.drawable.ic_stat_viberr)
            .setContentTitle(currentTitle)
            .setContentText(currentArtist)
            .setSubText(currentStation.ifEmpty { "Viberrr Studio" })
            .setContentIntent(openAppIntent)
            .setDeleteIntent(serviceAction(ACTION_STOP, 4))
            .setCategory(NotificationCompat.CATEGORY_TRANSPORT)
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setShowWhen(false)
            .setOnlyAlertOnce(true)
            .setColorized(true)
            .setOngoing(playing)
            .addAction(android.R.drawable.ic_media_previous, "Previous", serviceAction(ACTION_PREV, 1))
            .addAction(toggleIcon, toggleLabel, serviceAction(ACTION_TOGGLE, 2))
            .addAction(android.R.drawable.ic_media_next, "Next", serviceAction(ACTION_NEXT, 3))
            .setStyle(
                MediaStyle()
                    .setMediaSession(mediaSession.sessionToken)
                    .setShowActionsInCompactView(0, 1, 2)
            )

        currentArtwork?.let { bmp ->
            builder.setLargeIcon(bmp)
        }

        return builder.build()
    }

    private fun requestAudioFocus() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            if (focusRequest == null) {
                focusRequest = AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN)
                    .setAudioAttributes(
                        AudioAttributes.Builder()
                            .setUsage(AudioAttributes.USAGE_MEDIA)
                            .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                            .build()
                    )
                    .setOnAudioFocusChangeListener { change ->
                        if (change == AudioManager.AUDIOFOCUS_LOSS || change == AudioManager.AUDIOFOCUS_LOSS_TRANSIENT) {
                            isCurrentlyPlaying = false
                            updateMediaSession()
                            postMediaNotification(force = true)
                            onMediaAction?.invoke("pause", null)
                        }
                    }
                    .build()
            }
            focusRequest?.let { audioManager.requestAudioFocus(it) }
        }
    }

    private fun acquireLocks() {
        if (wakeLock == null) {
            val pm = getSystemService(Context.POWER_SERVICE) as PowerManager
            wakeLock = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "Viberrr::AudioWakeLock").apply {
                setReferenceCounted(false)
            }
        }
        if (wakeLock?.isHeld == false) {
            wakeLock?.acquire(4 * 60 * 60 * 1000L)
        }

        if (wifiLock == null) {
            val wm = applicationContext.getSystemService(Context.WIFI_SERVICE) as WifiManager
            @Suppress("DEPRECATION")
            wifiLock = wm.createWifiLock(WifiManager.WIFI_MODE_FULL_HIGH_PERF, "Viberrr::WifiLock").apply {
                setReferenceCounted(false)
            }
        }
        if (wifiLock?.isHeld == false) {
            wifiLock?.acquire()
        }
    }

    private fun releaseLocks() {
        try {
            if (wakeLock?.isHeld == true) wakeLock?.release()
            if (wifiLock?.isHeld == true) wifiLock?.release()
        } catch (_: Exception) {}
    }

    override fun onTaskRemoved(rootIntent: Intent?) {
        if (!isCurrentlyPlaying) {
            stopSelf()
        }
        super.onTaskRemoved(rootIntent)
    }

    override fun onDestroy() {
        super.onDestroy()
        isCurrentlyPlaying = false
        hasActiveSession = false
        releaseLocks()
        try { unregisterReceiver(noisyReceiver) } catch (_: Exception) {}
        mediaSession.release()
    }

    override fun onBind(intent: Intent?): IBinder? = null
}
