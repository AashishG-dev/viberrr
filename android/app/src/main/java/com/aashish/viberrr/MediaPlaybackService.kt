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
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.net.wifi.WifiManager
import android.os.Build
import android.os.IBinder
import android.os.PowerManager
import android.support.v4.media.MediaMetadataCompat
import android.support.v4.media.session.MediaSessionCompat
import android.support.v4.media.session.PlaybackStateCompat
import androidx.core.app.NotificationCompat
import androidx.media.app.NotificationCompat.MediaStyle

class MediaPlaybackService : Service() {

    companion object {
        const val CHANNEL_MEDIA = "viberr_media_playback"
        const val CHANNEL_EVENTS = "viberr_events"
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
                }
                val eventsChannel = NotificationChannel(
                    CHANNEL_EVENTS,
                    "Downloads & Alerts",
                    NotificationManager.IMPORTANCE_DEFAULT
                ).apply {
                    description = "Offline download completions and app events"
                }
                nm.createNotificationChannel(mediaChannel)
                nm.createNotificationChannel(eventsChannel)
            }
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
                .setSmallIcon(R.mipmap.ic_launcher)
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
    private var wakeLock: PowerManager.WakeLock? = null
    private var wifiLock: WifiManager.WifiLock? = null
    private var focusRequest: AudioFocusRequest? = null

    private var currentTitle = "Viberrr"
    private var currentArtist = "Viberrr Radio"
    private var currentStation = ""
    private var currentDuration = 0L
    private var currentPosition = 0L

    private val noisyReceiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            if (intent?.action == AudioManager.ACTION_AUDIO_BECOMING_NOISY && isCurrentlyPlaying) {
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
                override fun onPlay() { onMediaAction?.invoke("play", null) }
                override fun onPause() { onMediaAction?.invoke("pause", null) }
                override fun onSkipToNext() { onMediaAction?.invoke("next", null) }
                override fun onSkipToPrevious() { onMediaAction?.invoke("prev", null) }
                override fun onSeekTo(pos: Long) { onMediaAction?.invoke("seek", pos / 1000L) }
                override fun onStop() {
                    isCurrentlyPlaying = false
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
            ACTION_PLAY -> onMediaAction?.invoke("play", null)
            ACTION_PAUSE -> onMediaAction?.invoke("pause", null)
            ACTION_TOGGLE -> onMediaAction?.invoke("toggle", null)
            ACTION_NEXT -> onMediaAction?.invoke("next", null)
            ACTION_PREV -> onMediaAction?.invoke("prev", null)
            ACTION_STOP -> {
                isCurrentlyPlaying = false
                releaseLocks()
                stopForeground(STOP_FOREGROUND_REMOVE)
                stopSelf()
                return START_NOT_STICKY
            }
            ACTION_UPDATE -> {
                currentTitle = intent.getStringExtra("title") ?: currentTitle
                currentArtist = intent.getStringExtra("artist") ?: currentArtist
                currentStation = intent.getStringExtra("station") ?: currentStation
                currentDuration = intent.getLongExtra("duration", 0L)
                currentPosition = intent.getLongExtra("position", 0L)
                val playing = intent.getBooleanExtra("isPlaying", false)
                isCurrentlyPlaying = playing

                if (playing) {
                    requestAudioFocus()
                    acquireLocks()
                } else {
                    releaseLocks()
                }

                updateMediaSession()
                val notification = buildNotification(playing)
                startForeground(NOTIFICATION_ID, notification)
            }
        }
        return START_STICKY
    }

    private fun updateMediaSession() {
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

        mediaSession.setMetadata(
            MediaMetadataCompat.Builder()
                .putString(MediaMetadataCompat.METADATA_KEY_TITLE, currentTitle)
                .putString(MediaMetadataCompat.METADATA_KEY_ARTIST, currentArtist)
                .putString(MediaMetadataCompat.METADATA_KEY_ALBUM, currentStation.ifEmpty { "Viberrr" })
                .putLong(MediaMetadataCompat.METADATA_KEY_DURATION, currentDuration)
                .build()
        )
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

        return NotificationCompat.Builder(this, CHANNEL_MEDIA)
            .setSmallIcon(R.mipmap.ic_launcher)
            .setContentTitle(currentTitle)
            .setContentText(currentArtist)
            .setSubText(currentStation.ifEmpty { null })
            .setContentIntent(openAppIntent)
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setOngoing(playing)
            .addAction(android.R.drawable.ic_media_previous, "Previous", serviceAction(ACTION_PREV, 1))
            .addAction(toggleIcon, toggleLabel, serviceAction(ACTION_TOGGLE, 2))
            .addAction(android.R.drawable.ic_media_next, "Next", serviceAction(ACTION_NEXT, 3))
            .setStyle(
                MediaStyle()
                    .setMediaSession(mediaSession.sessionToken)
                    .setShowActionsInCompactView(0, 1, 2)
            )
            .build()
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

    override fun onDestroy() {
        super.onDestroy()
        isCurrentlyPlaying = false
        releaseLocks()
        try { unregisterReceiver(noisyReceiver) } catch (_: Exception) {}
        mediaSession.release()
    }

    override fun onBind(intent: Intent?): IBinder? = null
}
