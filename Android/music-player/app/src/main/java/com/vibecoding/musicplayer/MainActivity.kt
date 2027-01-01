package com.vibecoding.musicplayer

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.view.KeyEvent
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.activity.viewModels
import androidx.compose.runtime.SideEffect
import androidx.compose.runtime.getValue
import androidx.core.content.ContextCompat
import androidx.core.view.WindowCompat
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.vibecoding.musicplayer.data.PlayerFormatting
import com.vibecoding.musicplayer.ui.MusicPlayerApp
import com.vibecoding.musicplayer.ui.PlayerSystemActions
import com.vibecoding.musicplayer.ui.theme.LocalPlayerPalette
import com.vibecoding.musicplayer.ui.theme.MinimalMusicPlayerTheme
import com.vibecoding.musicplayer.viewmodel.ActiveSheet
import com.vibecoding.musicplayer.viewmodel.MusicPlayerViewModel

class MainActivity : ComponentActivity() {

    private val viewModel: MusicPlayerViewModel by viewModels()

    private val openFolderLauncher = registerForActivityResult(
        ActivityResultContracts.OpenDocumentTree()
    ) { uri ->
        if (uri != null) {
            requestNotificationPermissionIfNeeded()
            viewModel.loadSafFolder(uri)
        }
    }

    private val pickAudioFilesLauncher = registerForActivityResult(
        ActivityResultContracts.OpenMultipleDocuments()
    ) { uris ->
        if (uris.isNotEmpty()) {
            requestNotificationPermissionIfNeeded()
            viewModel.appendFiles(uris)
        }
    }

    private val importM3uLauncher = registerForActivityResult(
        ActivityResultContracts.OpenDocument()
    ) { uri ->
        if (uri != null) {
            requestNotificationPermissionIfNeeded()
            viewModel.importM3u(uri)
        }
    }

    private val exportM3uLauncher = registerForActivityResult(
        ActivityResultContracts.CreateDocument("audio/x-mpegurl")
    ) { uri ->
        if (uri != null) {
            viewModel.exportM3uToUri(uri)
        }
    }

    private val audioPermissionLauncher = registerForActivityResult(
        ActivityResultContracts.RequestPermission()
    ) { granted ->
        if (granted) {
            requestNotificationPermissionIfNeeded()
            viewModel.scanDeviceMusic()
        }
    }

    private val notificationPermissionLauncher = registerForActivityResult(
        ActivityResultContracts.RequestPermission()
    ) { _ ->
        // Playback works regardless of notification permission
    }

    private var askedNotificationPermission = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()

        handleIncomingIntent(intent)

        val systemActions = PlayerSystemActions(
            onPickFolder = { openFolderLauncher.launch(null) },
            onScanDeviceMusic = { triggerDeviceMusicScan() },
            onPickAudioFiles = { pickAudioFilesLauncher.launch(arrayOf("audio/*")) },
            onImportM3u = {
                importM3uLauncher.launch(
                    arrayOf(
                        "audio/x-mpegurl",
                        "application/vnd.apple.mpegurl",
                        "text/plain",
                        "*/*",
                    )
                )
            },
            onExportM3u = { tracksOverride, suggestedName ->
                viewModel.prepareExportTracks(tracksOverride)
                exportM3uLauncher.launch(viewModel.suggestedExportFileName(suggestedName))
            },
        )

        setContent {
            val state by viewModel.uiState.collectAsStateWithLifecycle()
            MinimalMusicPlayerTheme(themeMode = state.prefs.themeMode) {
                val palette = LocalPlayerPalette.current
                SideEffect {
                    val controller = WindowCompat.getInsetsController(window, window.decorView)
                    controller.isAppearanceLightStatusBars = !palette.isDark
                    controller.isAppearanceLightNavigationBars = !palette.isDark
                }
                MusicPlayerApp(
                    state = state,
                    viewModel = viewModel,
                    systemActions = systemActions,
                )
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        handleIncomingIntent(intent)
    }

    override fun onResume() {
        super.onResume()
        viewModel.onAppResumed()
    }

    override fun onPause() {
        viewModel.persistSessionNow()
        super.onPause()
    }

    override fun onStop() {
        viewModel.onAppBackgrounded()
        super.onStop()
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent?): Boolean {
        val ev = event ?: return super.onKeyDown(keyCode, event)

        // Hardware media keys work regardless of open overlays
        when (keyCode) {
            KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE -> {
                viewModel.togglePlayPause()
                return true
            }
            KeyEvent.KEYCODE_MEDIA_PLAY -> {
                viewModel.play()
                return true
            }
            KeyEvent.KEYCODE_MEDIA_PAUSE -> {
                viewModel.pause()
                return true
            }
            KeyEvent.KEYCODE_MEDIA_STOP -> {
                viewModel.stop()
                return true
            }
            KeyEvent.KEYCODE_MEDIA_NEXT -> {
                viewModel.nextTrack()
                return true
            }
            KeyEvent.KEYCODE_MEDIA_PREVIOUS -> {
                viewModel.previousTrack()
                return true
            }
        }

        val ctrl = ev.isCtrlPressed
        val shift = ev.isShiftPressed

        if (ctrl) {
            when (keyCode) {
                KeyEvent.KEYCODE_H -> if (!shift) {
                    viewModel.continueFromHandoff()
                    return true
                }
                KeyEvent.KEYCODE_L -> {
                    viewModel.openSheet(ActiveSheet.PLAYLISTS)
                    return true
                }
                KeyEvent.KEYCODE_S -> {
                    viewModel.openSavePlaylistDialog()
                    return true
                }
                KeyEvent.KEYCODE_D -> if (shift) {
                    viewModel.cycleThemeMode()
                    return true
                }
                KeyEvent.KEYCODE_M -> {
                    viewModel.toggleMonospace()
                    return true
                }
                KeyEvent.KEYCODE_EQUALS, KeyEvent.KEYCODE_PLUS -> {
                    viewModel.adjustFontSize(1)
                    return true
                }
                KeyEvent.KEYCODE_MINUS -> {
                    viewModel.adjustFontSize(-1)
                    return true
                }
                KeyEvent.KEYCODE_0 -> {
                    viewModel.resetFontSize()
                    return true
                }
            }
        }

        // Single-key shortcuts only when no sheet or dialog is capturing text input
        val ui = viewModel.uiState.value
        if (ui.activeSheet == ActiveSheet.NONE && !ui.showSaveDialog && !ctrl && !ev.isAltPressed) {
            when (keyCode) {
                KeyEvent.KEYCODE_SPACE -> {
                    viewModel.togglePlayPause()
                    return true
                }
                KeyEvent.KEYCODE_DPAD_LEFT -> {
                    val step = if (shift) PlayerFormatting.SEEK_LARGE_STEP_MS else PlayerFormatting.SEEK_STEP_MS
                    viewModel.seekRelative(-step)
                    return true
                }
                KeyEvent.KEYCODE_DPAD_RIGHT -> {
                    val step = if (shift) PlayerFormatting.SEEK_LARGE_STEP_MS else PlayerFormatting.SEEK_STEP_MS
                    viewModel.seekRelative(step)
                    return true
                }
                KeyEvent.KEYCODE_N, KeyEvent.KEYCODE_DPAD_DOWN -> {
                    viewModel.nextTrack()
                    return true
                }
                KeyEvent.KEYCODE_P, KeyEvent.KEYCODE_DPAD_UP -> {
                    viewModel.previousTrack()
                    return true
                }
                KeyEvent.KEYCODE_S -> {
                    viewModel.toggleShuffle()
                    return true
                }
                KeyEvent.KEYCODE_R -> {
                    viewModel.cycleRepeatMode()
                    return true
                }
                KeyEvent.KEYCODE_H -> {
                    viewModel.togglePlaylistVisible()
                    return true
                }
                KeyEvent.KEYCODE_T -> {
                    viewModel.openSheet(ActiveSheet.SLEEP_TIMER)
                    return true
                }
                KeyEvent.KEYCODE_L, KeyEvent.KEYCODE_SLASH -> {
                    viewModel.openSheet(ActiveSheet.SWITCHER)
                    return true
                }
            }
        }

        return super.onKeyDown(keyCode, event)
    }

    private fun handleIncomingIntent(intent: Intent?) {
        if (intent?.action == Intent.ACTION_VIEW) {
            val uri = intent.data ?: return
            requestNotificationPermissionIfNeeded()
            viewModel.openExternalUri(uri)
        }
    }

    private fun triggerDeviceMusicScan() {
        val permission = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            Manifest.permission.READ_MEDIA_AUDIO
        } else {
            Manifest.permission.READ_EXTERNAL_STORAGE
        }
        val granted = ContextCompat.checkSelfPermission(this, permission) == PackageManager.PERMISSION_GRANTED
        if (granted) {
            requestNotificationPermissionIfNeeded()
            viewModel.scanDeviceMusic()
        } else {
            audioPermissionLauncher.launch(permission)
        }
    }

    private fun requestNotificationPermissionIfNeeded() {
        if (askedNotificationPermission) return
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            val granted = ContextCompat.checkSelfPermission(
                this,
                Manifest.permission.POST_NOTIFICATIONS,
            ) == PackageManager.PERMISSION_GRANTED
            if (!granted) {
                askedNotificationPermission = true
                notificationPermissionLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
            }
        }
    }
}
