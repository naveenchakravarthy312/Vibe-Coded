package com.vibecoding.musicplayer.playback

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Intent
import android.content.pm.ServiceInfo
import android.graphics.drawable.Icon
import android.media.MediaMetadata
import android.media.session.MediaSession
import android.media.session.PlaybackState
import android.os.Build
import android.os.IBinder
import com.vibecoding.musicplayer.MainActivity
import com.vibecoding.musicplayer.R
import com.vibecoding.musicplayer.data.PlaybackSnapshot
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.collectLatest
import kotlinx.coroutines.launch

/**
 * Background media playback foreground service exposing system MediaSession
 * (lock screen, Quick Settings, Bluetooth/headset/car controls) and a clean,
 * text-only MediaStyle notification (strictly zero album art).
 */
class PlaybackService : Service() {

    private val serviceScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private lateinit var controller: PlaybackController
    private lateinit var mediaSession: MediaSession
    private lateinit var notificationManager: NotificationManager

    private var lastMetadataKey: String = ""
    private var lastPlayingState: Boolean? = null
    private var isForeground = false

    override fun onCreate() {
        super.onCreate()
        controller = PlaybackController.getInstance(applicationContext)
        notificationManager = getSystemService(NotificationManager::class.java)
        ensureNotificationChannel()

        mediaSession = MediaSession(this, "MinimalMusicPlayerSession").apply {
            val pb = this@PlaybackService.controller
            setCallback(object : MediaSession.Callback() {
                override fun onPlay() {
                    pb.play()
                }

                override fun onPause() {
                    pb.pause()
                }

                override fun onStop() {
                    pb.stop()
                }

                override fun onSkipToNext() {
                    pb.nextTrack(manual = true)
                }

                override fun onSkipToPrevious() {
                    pb.previousTrack()
                }

                override fun onSeekTo(pos: Long) {
                    pb.seekTo(pos)
                }
            })
            isActive = true
        }

        serviceScope.launch {
            controller.state.collectLatest { snapshot ->
                syncMediaSessionAndNotification(snapshot)
            }
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_PREV -> controller.previousTrack()
            ACTION_PLAY_PAUSE -> controller.togglePlayPause()
            ACTION_NEXT -> controller.nextTrack(manual = true)
            ACTION_STOP -> {
                controller.stop()
                stopForegroundAndSelf()
                return START_NOT_STICKY
            }
            ACTION_STOP_SERVICE -> {
                stopForegroundAndSelf()
                return START_NOT_STICKY
            }
            else -> {
                val snap = controller.state.value
                if (snap.currentTrack == null && intent?.action == ACTION_START_OR_UPDATE) {
                    val placeholder = buildNotification(getString(R.string.app_name), "", false)
                    startForegroundCompat(placeholder)
                    stopForegroundAndSelf()
                } else {
                    syncMediaSessionAndNotification(snap, forceNotification = true)
                }
            }
        }
        return START_NOT_STICKY
    }

    override fun onTaskRemoved(rootIntent: Intent?) {
        super.onTaskRemoved(rootIntent)
        if (!controller.state.value.isPlaying) {
            stopForegroundAndSelf()
        }
    }

    override fun onDestroy() {
        serviceScope.cancel()
        runCatching {
            mediaSession.isActive = false
            mediaSession.release()
        }
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    private fun syncMediaSessionAndNotification(
        snapshot: PlaybackSnapshot,
        forceNotification: Boolean = false,
    ) {
        val track = snapshot.currentTrack
        if (track == null) {
            mediaSession.setPlaybackState(
                PlaybackState.Builder()
                    .setState(PlaybackState.STATE_STOPPED, 0L, 0f)
                    .setActions(PlaybackState.ACTION_PLAY)
                    .build()
            )
            if (isForeground) {
                stopForegroundAndSelf()
            }
            return
        }

        // Publish strictly text metadata (never METADATA_KEY_ALBUM_ART or ART)
        val metaKey = "${track.uri}|${track.title}|${track.artist}|${snapshot.durationMs}"
        val metadataChanged = metaKey != lastMetadataKey
        if (metadataChanged) {
            lastMetadataKey = metaKey
            val metadata = MediaMetadata.Builder()
                .putString(MediaMetadata.METADATA_KEY_TITLE, track.title)
                .putString(MediaMetadata.METADATA_KEY_ARTIST, track.artist)
                .putLong(MediaMetadata.METADATA_KEY_DURATION, snapshot.durationMs.coerceAtLeast(0L))
                .build()
            mediaSession.setMetadata(metadata)
        }

        val pbState = when {
            snapshot.isPlaying -> PlaybackState.STATE_PLAYING
            snapshot.isPaused -> PlaybackState.STATE_PAUSED
            else -> PlaybackState.STATE_STOPPED
        }
        val actions = PlaybackState.ACTION_PLAY_PAUSE or
            PlaybackState.ACTION_PLAY or
            PlaybackState.ACTION_PAUSE or
            PlaybackState.ACTION_SKIP_TO_NEXT or
            PlaybackState.ACTION_SKIP_TO_PREVIOUS or
            PlaybackState.ACTION_SEEK_TO or
            PlaybackState.ACTION_STOP

        mediaSession.setPlaybackState(
            PlaybackState.Builder()
                .setState(pbState, snapshot.positionMs, if (snapshot.isPlaying) 1.0f else 0f)
                .setActions(actions)
                .build()
        )

        val playingChanged = lastPlayingState != snapshot.isPlaying
        if (forceNotification || metadataChanged || playingChanged || !isForeground) {
            lastPlayingState = snapshot.isPlaying
            val notification = buildNotification(track.title, track.artist, snapshot.isPlaying)
            if (snapshot.isPlaying) {
                startForegroundCompat(notification)
            } else if (isForeground) {
                // Keep paused notification visible and dismissible
                stopForeground(STOP_FOREGROUND_DETACH)
                isForeground = false
                runCatching { notificationManager.notify(NOTIFICATION_ID, notification) }
            } else if (forceNotification) {
                startForegroundCompat(notification)
            }
        }
    }

    private fun startForegroundCompat(notification: Notification) {
        runCatching {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                startForeground(
                    NOTIFICATION_ID,
                    notification,
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK,
                )
            } else {
                startForeground(NOTIFICATION_ID, notification)
            }
            isForeground = true
        }
    }

    private fun stopForegroundAndSelf() {
        runCatching {
            if (isForeground) {
                stopForeground(STOP_FOREGROUND_REMOVE)
                isForeground = false
            }
            notificationManager.cancel(NOTIFICATION_ID)
        }
        stopSelf()
    }

    private fun buildNotification(title: String, artist: String, isPlaying: Boolean): Notification {
        val openAppIntent = PendingIntent.getActivity(
            this,
            0,
            Intent(this, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
            },
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val prevAction = Notification.Action.Builder(
            Icon.createWithResource(this, android.R.drawable.ic_media_previous),
            "Previous",
            serviceActionIntent(ACTION_PREV, 1),
        ).build()

        val playPauseAction = Notification.Action.Builder(
            Icon.createWithResource(
                this,
                if (isPlaying) android.R.drawable.ic_media_pause else android.R.drawable.ic_media_play,
            ),
            if (isPlaying) "Pause" else "Play",
            serviceActionIntent(ACTION_PLAY_PAUSE, 2),
        ).build()

        val nextAction = Notification.Action.Builder(
            Icon.createWithResource(this, android.R.drawable.ic_media_next),
            "Next",
            serviceActionIntent(ACTION_NEXT, 3),
        ).build()

        val stopAction = Notification.Action.Builder(
            Icon.createWithResource(this, android.R.drawable.ic_menu_close_clear_cancel),
            "Stop",
            serviceActionIntent(ACTION_STOP, 4),
        ).build()

        val style = Notification.MediaStyle()
            .setMediaSession(mediaSession.sessionToken)
            .setShowActionsInCompactView(0, 1, 2)

        return Notification.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_stat_music)
            .setContentTitle(title)
            .setContentText(artist)
            .setContentIntent(openAppIntent)
            .setOngoing(isPlaying)
            .setOnlyAlertOnce(true)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .setStyle(style)
            .addAction(prevAction)
            .addAction(playPauseAction)
            .addAction(nextAction)
            .addAction(stopAction)
            .build()
    }

    private fun serviceActionIntent(action: String, requestCode: Int): PendingIntent {
        val intent = Intent(this, PlaybackService::class.java).apply {
            this.action = action
        }
        return PendingIntent.getService(
            this,
            requestCode,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    private fun ensureNotificationChannel() {
        val channel = NotificationChannel(
            CHANNEL_ID,
            getString(R.string.notification_channel_name),
            NotificationManager.IMPORTANCE_LOW,
        ).apply {
            description = getString(R.string.notification_channel_desc)
            setShowBadge(false)
            lockscreenVisibility = Notification.VISIBILITY_PUBLIC
        }
        notificationManager.createNotificationChannel(channel)
    }

    companion object {
        const val CHANNEL_ID = "music_playback"
        const val NOTIFICATION_ID = 4102

        const val ACTION_START_OR_UPDATE = "com.vibecoding.musicplayer.action.START_OR_UPDATE"
        const val ACTION_PLAY_PAUSE = "com.vibecoding.musicplayer.action.PLAY_PAUSE"
        const val ACTION_PREV = "com.vibecoding.musicplayer.action.PREV"
        const val ACTION_NEXT = "com.vibecoding.musicplayer.action.NEXT"
        const val ACTION_STOP = "com.vibecoding.musicplayer.action.STOP"
        const val ACTION_STOP_SERVICE = "com.vibecoding.musicplayer.action.STOP_SERVICE"
    }
}
