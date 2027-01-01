package com.vibecoding.musicplayer.ui

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.combinedClickable
import androidx.compose.foundation.gestures.detectHorizontalDragGestures
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Add
import androidx.compose.material.icons.rounded.ArrowDownward
import androidx.compose.material.icons.rounded.ArrowUpward
import androidx.compose.material.icons.rounded.Bedtime
import androidx.compose.material.icons.rounded.BookmarkAdd
import androidx.compose.material.icons.rounded.Close
import androidx.compose.material.icons.rounded.DeleteOutline
import androidx.compose.material.icons.rounded.FileDownload
import androidx.compose.material.icons.rounded.FileUpload
import androidx.compose.material.icons.rounded.FolderOpen
import androidx.compose.material.icons.rounded.Forward5
import androidx.compose.material.icons.rounded.LibraryMusic
import androidx.compose.material.icons.rounded.Pause
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material.icons.automirrored.rounded.QueueMusic
import androidx.compose.material.icons.rounded.PushPin
import androidx.compose.material.icons.rounded.Repeat
import androidx.compose.material.icons.rounded.RepeatOne
import androidx.compose.material.icons.rounded.Replay5
import androidx.compose.material.icons.rounded.Search
import androidx.compose.material.icons.rounded.Shuffle
import androidx.compose.material.icons.rounded.SkipNext
import androidx.compose.material.icons.rounded.SkipPrevious
import androidx.compose.material.icons.rounded.Tune
import androidx.compose.material.icons.rounded.VisibilityOff
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.rememberModalBottomSheetState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.vibecoding.musicplayer.data.AppThemeMode
import com.vibecoding.musicplayer.data.PlayerFormatting
import com.vibecoding.musicplayer.data.PlayerPreferences
import com.vibecoding.musicplayer.data.RepeatMode
import com.vibecoding.musicplayer.data.SavedPlaylist
import com.vibecoding.musicplayer.data.SleepTimerMath
import com.vibecoding.musicplayer.data.SleepTimerMode
import com.vibecoding.musicplayer.data.SleepTimerState
import com.vibecoding.musicplayer.data.Track
import com.vibecoding.musicplayer.handoff.HandoffDecider
import com.vibecoding.musicplayer.handoff.RemotePlaybackState
import com.vibecoding.musicplayer.ui.theme.JetBrainsMono
import com.vibecoding.musicplayer.ui.theme.LocalPlayerPalette
import com.vibecoding.musicplayer.ui.theme.RobotoSans
import com.vibecoding.musicplayer.viewmodel.ActiveSheet
import com.vibecoding.musicplayer.viewmodel.MusicPlayerUiState
import com.vibecoding.musicplayer.viewmodel.MusicPlayerViewModel
import java.util.Locale

data class PlayerSystemActions(
    val onPickFolder: () -> Unit,
    val onScanDeviceMusic: () -> Unit,
    val onPickAudioFiles: () -> Unit,
    val onImportM3u: () -> Unit,
    val onExportM3u: (tracksOverride: List<Track>?, suggestedName: String?) -> Unit,
)

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun MusicPlayerApp(
    state: MusicPlayerUiState,
    viewModel: MusicPlayerViewModel,
    systemActions: PlayerSystemActions,
) {
    val palette = LocalPlayerPalette.current
    val primaryFont = if (state.prefs.useMonospacePrimary) JetBrainsMono else RobotoSans
    val playback = state.playback
    val hasTracks = playback.tracks.isNotEmpty()
    val showTable = state.prefs.showPlaylist && hasTracks

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(palette.canvas)
            .statusBarsPadding()
            .navigationBarsPadding()
            .imePadding(),
    ) {
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(horizontal = 24.dp),
        ) {
            // Top whisper-quiet navigation strip (zero card chrome)
            TopMinimalStrip(
                playlistName = state.activePlaylistName,
                modified = state.playlistModified,
                hasTracks = hasTracks,
                showPlaylist = state.prefs.showPlaylist,
                sleepTimer = playback.sleepTimer,
                onOpenPlaylists = { viewModel.openSheet(ActiveSheet.PLAYLISTS) },
                onOpenSources = { viewModel.openSheet(ActiveSheet.SOURCES) },
                onOpenSwitcher = { viewModel.openSheet(ActiveSheet.SWITCHER) },
                onTogglePlaylist = { viewModel.togglePlaylistVisible() },
                onOpenSleepTimer = { viewModel.openSheet(ActiveSheet.SLEEP_TIMER) },
                onOpenSettings = { viewModel.openSheet(ActiveSheet.SETTINGS) },
            )

            val remotePb = state.remotePlayback
            if (state.showHandoffBanner && remotePb != null) {
                HandoffWhisperBar(
                    remote = remotePb,
                    onContinue = { viewModel.continueFromHandoff() },
                    onDismiss = { viewModel.dismissHandoffBanner() },
                )
            }

            if (!hasTracks) {
                Box(
                    modifier = Modifier
                        .weight(1f)
                        .fillMaxWidth(),
                    contentAlignment = Alignment.Center,
                ) {
                    EmptyLibraryCanvas(
                        isScanning = state.isScanning,
                        primaryFont = primaryFont,
                        fontSizeSp = state.prefs.fontSizeSp,
                        onOpenFolder = systemActions.onPickFolder,
                        onScanDevice = systemActions.onScanDeviceMusic,
                        onImportM3u = systemActions.onImportM3u,
                        onOpenPlaylists = if (state.savedPlaylists.isNotEmpty()) {
                            { viewModel.openSheet(ActiveSheet.PLAYLISTS) }
                        } else null,
                    )
                }
            } else if (!showTable) {
                // Playlist hidden (H): center Now Playing serenely on full-bleed canvas
                Box(
                    modifier = Modifier
                        .weight(1f)
                        .fillMaxWidth(),
                    contentAlignment = Alignment.Center,
                ) {
                    NowPlayingBlock(
                        title = playback.currentTrack?.title ?: "—",
                        artist = playback.currentTrack?.artist ?: "",
                        positionMs = playback.positionMs,
                        durationMs = playback.durationMs,
                        isPlaying = playback.isPlaying,
                        shuffle = playback.shuffle,
                        repeatMode = playback.repeatMode,
                        primaryFont = primaryFont,
                        fontSizeSp = state.prefs.fontSizeSp,
                        compact = false,
                        onSeek = { viewModel.seekTo(it) },
                        onToggleShuffle = { viewModel.toggleShuffle() },
                        onPrevious = { viewModel.previousTrack() },
                        onSeekBack = { viewModel.seekRelative(-PlayerFormatting.SEEK_STEP_MS) },
                        onTogglePlayPause = { viewModel.togglePlayPause() },
                        onSeekForward = { viewModel.seekRelative(PlayerFormatting.SEEK_STEP_MS) },
                        onNext = { viewModel.nextTrack() },
                        onCycleRepeat = { viewModel.cycleRepeatMode() },
                    )
                }
            } else {
                // Standard view: Now Playing top + pixel-aligned 4-column playlist table below
                Spacer(modifier = Modifier.height(10.dp))
                NowPlayingBlock(
                    title = playback.currentTrack?.title ?: "—",
                    artist = playback.currentTrack?.artist ?: "",
                    positionMs = playback.positionMs,
                    durationMs = playback.durationMs,
                    isPlaying = playback.isPlaying,
                    shuffle = playback.shuffle,
                    repeatMode = playback.repeatMode,
                    primaryFont = primaryFont,
                    fontSizeSp = state.prefs.fontSizeSp,
                    compact = true,
                    onSeek = { viewModel.seekTo(it) },
                    onToggleShuffle = { viewModel.toggleShuffle() },
                    onPrevious = { viewModel.previousTrack() },
                    onSeekBack = { viewModel.seekRelative(-PlayerFormatting.SEEK_STEP_MS) },
                    onTogglePlayPause = { viewModel.togglePlayPause() },
                    onSeekForward = { viewModel.seekRelative(PlayerFormatting.SEEK_STEP_MS) },
                    onNext = { viewModel.nextTrack() },
                    onCycleRepeat = { viewModel.cycleRepeatMode() },
                )
                Spacer(modifier = Modifier.height(14.dp))
                HorizontalDivider(thickness = 1.dp, color = palette.border)
                PlaylistTable(
                    tracks = playback.tracks,
                    currentIndex = playback.currentIndex,
                    primaryFont = primaryFont,
                    fontSizeSp = state.prefs.fontSizeSp,
                    modifier = Modifier
                        .weight(1f)
                        .fillMaxWidth(),
                    onSelectTrack = { viewModel.playTrackAt(it) },
                    onMoveUp = { idx -> if (idx > 0) viewModel.reorderTrack(idx, idx - 1) },
                    onMoveDown = { idx ->
                        if (idx < playback.tracks.lastIndex) viewModel.reorderTrack(idx, idx + 1)
                    },
                    onRemove = { viewModel.removeTrackAt(it) },
                )
            }

            // Whisper-quiet bottom telemetry
            BottomTelemetryBar(
                state = state,
                onUndo = { viewModel.performUndo() },
                onSavePlaylist = { viewModel.openSavePlaylistDialog() },
            )
        }
    }

    // -----------------------------------------------------------------------
    // ModalBottomSheet Overlays
    // -----------------------------------------------------------------------
    when (state.activeSheet) {
        ActiveSheet.SWITCHER -> {
            ModalBottomSheet(
                onDismissRequest = { viewModel.closeSheet() },
                sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true),
                containerColor = palette.surface,
                contentColor = palette.fg,
            ) {
                TrackSwitcherSheet(
                    tracks = playback.tracks,
                    currentIndex = playback.currentIndex,
                    primaryFont = primaryFont,
                    onSelect = { idx ->
                        viewModel.playTrackAt(idx)
                        viewModel.closeSheet()
                    },
                    onMoveUp = { idx -> if (idx > 0) viewModel.reorderTrack(idx, idx - 1) },
                    onMoveDown = { idx ->
                        if (idx < playback.tracks.lastIndex) viewModel.reorderTrack(idx, idx + 1)
                    },
                    onRemove = { viewModel.removeTrackAt(it) },
                )
            }
        }

        ActiveSheet.PLAYLISTS -> {
            ModalBottomSheet(
                onDismissRequest = { viewModel.closeSheet() },
                sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true),
                containerColor = palette.surface,
                contentColor = palette.fg,
            ) {
                SavedPlaylistsSheet(
                    playlists = state.savedPlaylists,
                    activePlaylistId = state.activePlaylistId,
                    hasCurrentTracks = hasTracks,
                    primaryFont = primaryFont,
                    onSaveCurrent = {
                        viewModel.closeSheet()
                        viewModel.openSavePlaylistDialog()
                    },
                    onImportM3u = {
                        viewModel.closeSheet()
                        systemActions.onImportM3u()
                    },
                    onLoad = { viewModel.loadSavedPlaylist(it) },
                    onTogglePin = { viewModel.togglePinPlaylist(it) },
                    onExport = { pl ->
                        systemActions.onExportM3u(pl.tracks, pl.name)
                    },
                    onDelete = { viewModel.deleteSavedPlaylist(it) },
                )
            }
        }

        ActiveSheet.SOURCES -> {
            ModalBottomSheet(
                onDismissRequest = { viewModel.closeSheet() },
                sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true),
                containerColor = palette.surface,
                contentColor = palette.fg,
            ) {
                SourcesSheet(
                    hasTracks = hasTracks,
                    lastFolderLabel = state.prefs.lastFolderLabel,
                    onPickFolder = {
                        viewModel.closeSheet()
                        systemActions.onPickFolder()
                    },
                    onScanDeviceMusic = {
                        viewModel.closeSheet()
                        systemActions.onScanDeviceMusic()
                    },
                    onPickFiles = {
                        viewModel.closeSheet()
                        systemActions.onPickAudioFiles()
                    },
                    onImportM3u = {
                        viewModel.closeSheet()
                        systemActions.onImportM3u()
                    },
                    onExportM3u = {
                        viewModel.closeSheet()
                        systemActions.onExportM3u(null, null)
                    },
                    onSaveCurrent = {
                        viewModel.closeSheet()
                        viewModel.openSavePlaylistDialog()
                    },
                    onClearQueue = { viewModel.clearQueue() },
                )
            }
        }

        ActiveSheet.SLEEP_TIMER -> {
            ModalBottomSheet(
                onDismissRequest = { viewModel.closeSheet() },
                sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true),
                containerColor = palette.surface,
                contentColor = palette.fg,
            ) {
                SleepTimerSheet(
                    sleepTimer = playback.sleepTimer,
                    hasTracks = hasTracks,
                    onStartMinutes = { viewModel.startSleepTimer(it) },
                    onExtendMinutes = { viewModel.extendSleepTimer(it) },
                    onStartEndOfTrack = { viewModel.startSleepTimerEndOfTrack() },
                    onToggleFadeOut = { viewModel.setSleepTimerFadeOut(it) },
                    onCancel = { viewModel.cancelSleepTimer() },
                )
            }
        }

        ActiveSheet.SETTINGS -> {
            ModalBottomSheet(
                onDismissRequest = { viewModel.closeSheet() },
                sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true),
                containerColor = palette.surface,
                contentColor = palette.fg,
            ) {
                AppearanceSettingsSheet(
                    prefs = state.prefs,
                    handoffConnected = state.handoffConnected,
                    onSelectTheme = { viewModel.setThemeMode(it) },
                    onToggleMono = { viewModel.toggleMonospace() },
                    onAdjustFont = { viewModel.adjustFontSize(it) },
                    onResetFont = { viewModel.resetFontSize() },
                    onTogglePlaylist = { viewModel.togglePlaylistVisible() },
                    onSaveHandoff = { url, tok, name ->
                        viewModel.saveHandoffConfig(url, tok, name)
                    },
                )
            }
        }

        ActiveSheet.NONE -> Unit
    }

    if (state.showSaveDialog) {
        SavePlaylistDialog(
            initialName = state.activePlaylistName.ifBlank {
                PlayerFormatting.autoGeneratePlaylistName(state.prefs.lastFolderLabel)
            },
            isEditingExisting = state.activePlaylistId != null,
            onDismiss = { viewModel.dismissSavePlaylistDialog() },
            onSave = { name, saveAsNew -> viewModel.saveCurrentPlaylist(name, saveAsNew) },
        )
    }
}

@Composable
private fun TopMinimalStrip(
    playlistName: String,
    modified: Boolean,
    hasTracks: Boolean,
    showPlaylist: Boolean,
    sleepTimer: SleepTimerState,
    onOpenPlaylists: () -> Unit,
    onOpenSources: () -> Unit,
    onOpenSwitcher: () -> Unit,
    onTogglePlaylist: () -> Unit,
    onOpenSleepTimer: () -> Unit,
    onOpenSettings: () -> Unit,
) {
    val palette = LocalPlayerPalette.current
    val label = buildString {
        append(playlistName.ifBlank { "minimal music" })
        if (modified) append(" •")
    }

    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(top = 8.dp, bottom = 4.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Text(
            text = label,
            fontFamily = JetBrainsMono,
            fontSize = 12.sp,
            color = palette.meta,
            maxLines = 1,
            overflow = TextOverflow.Ellipsis,
            modifier = Modifier
                .weight(1f)
                .clip(RoundedCornerShape(4.dp))
                .clickable(onClick = onOpenPlaylists)
                .padding(vertical = 8.dp, horizontal = 2.dp),
        )
        if (sleepTimer.isActive) {
            val badgeText = when (sleepTimer.mode) {
                SleepTimerMode.COUNTDOWN -> PlayerFormatting.formatSleepCountdown(sleepTimer.remainingMs)
                SleepTimerMode.END_OF_TRACK -> "end"
                SleepTimerMode.OFF -> ""
            }
            Row(
                modifier = Modifier
                    .clip(RoundedCornerShape(5.dp))
                    .background(palette.selBg)
                    .clickable(onClick = onOpenSleepTimer)
                    .padding(horizontal = 7.dp, vertical = 4.dp),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(4.dp),
            ) {
                Icon(
                    imageVector = Icons.Rounded.Bedtime,
                    contentDescription = "Sleep timer active",
                    tint = palette.selFg,
                    modifier = Modifier.size(13.dp),
                )
                Text(
                    text = badgeText,
                    fontFamily = JetBrainsMono,
                    fontSize = 10.5.sp,
                    color = palette.selFg,
                    style = TextStyle(fontFeatureSettings = "tnum"),
                )
            }
            Spacer(modifier = Modifier.width(2.dp))
        } else {
            MinimalIconAction(
                icon = Icons.Rounded.Bedtime,
                contentDescription = "Sleep timer",
                tint = palette.secondary,
                onClick = onOpenSleepTimer,
            )
        }
        MinimalIconAction(
            icon = Icons.Rounded.FolderOpen,
            contentDescription = "Open music sources",
            tint = palette.secondary,
            onClick = onOpenSources,
        )
        if (hasTracks) {
            MinimalIconAction(
                icon = Icons.Rounded.Search,
                contentDescription = "Search queue",
                tint = palette.secondary,
                onClick = onOpenSwitcher,
            )
            MinimalIconAction(
                icon = if (showPlaylist) Icons.AutoMirrored.Rounded.QueueMusic else Icons.Rounded.VisibilityOff,
                contentDescription = if (showPlaylist) "Hide playlist" else "Show playlist",
                tint = if (showPlaylist) palette.fg else palette.meta,
                onClick = onTogglePlaylist,
            )
        }
        MinimalIconAction(
            icon = Icons.Rounded.Tune,
            contentDescription = "Appearance and shortcuts",
            tint = palette.secondary,
            onClick = onOpenSettings,
        )
    }
}

@Composable
private fun MinimalIconAction(
    icon: ImageVector,
    contentDescription: String,
    tint: Color,
    onClick: () -> Unit,
) {
    Box(
        modifier = Modifier
            .size(36.dp)
            .clip(RoundedCornerShape(6.dp))
            .clickable(onClick = onClick),
        contentAlignment = Alignment.Center,
    ) {
        Icon(
            imageVector = icon,
            contentDescription = contentDescription,
            tint = tint,
            modifier = Modifier.size(19.dp),
        )
    }
}

@Composable
private fun EmptyLibraryCanvas(
    isScanning: Boolean,
    primaryFont: FontFamily,
    fontSizeSp: Int,
    onOpenFolder: () -> Unit,
    onScanDevice: () -> Unit,
    onImportM3u: () -> Unit,
    onOpenPlaylists: (() -> Unit)?,
) {
    val palette = LocalPlayerPalette.current
    Column(
        horizontalAlignment = Alignment.CenterHorizontally,
        modifier = Modifier.fillMaxWidth(),
    ) {
        Text(
            text = if (isScanning) "scanning audio..." else "no tracks loaded",
            fontFamily = primaryFont,
            fontWeight = FontWeight.SemiBold,
            fontSize = (fontSizeSp + 4).sp,
            color = palette.fg,
        )
        Spacer(modifier = Modifier.height(6.dp))
        Text(
            text = "offline · zero cover art · distraction-free",
            fontFamily = JetBrainsMono,
            fontSize = 11.5.sp,
            color = palette.meta,
        )
        Spacer(modifier = Modifier.height(26.dp))
        Row(
            horizontalArrangement = Arrangement.spacedBy(10.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            FlatActionPill(label = "open folder", emphasized = true, onClick = onOpenFolder)
            FlatActionPill(label = "device music", emphasized = false, onClick = onScanDevice)
        }
        Spacer(modifier = Modifier.height(10.dp))
        Row(
            horizontalArrangement = Arrangement.spacedBy(16.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text(
                text = "import .m3u8",
                fontFamily = JetBrainsMono,
                fontSize = 12.sp,
                color = palette.secondary,
                modifier = Modifier
                    .clip(RoundedCornerShape(4.dp))
                    .clickable(onClick = onImportM3u)
                    .padding(horizontal = 8.dp, vertical = 6.dp),
            )
            if (onOpenPlaylists != null) {
                Text(
                    text = "saved playlists",
                    fontFamily = JetBrainsMono,
                    fontSize = 12.sp,
                    color = palette.secondary,
                    modifier = Modifier
                        .clip(RoundedCornerShape(4.dp))
                        .clickable(onClick = onOpenPlaylists)
                        .padding(horizontal = 8.dp, vertical = 6.dp),
                )
            }
        }
    }
}

@Composable
private fun FlatActionPill(
    label: String,
    emphasized: Boolean,
    onClick: () -> Unit,
) {
    val palette = LocalPlayerPalette.current
    val borderColor = if (emphasized) palette.fg.copy(alpha = 0.45f) else palette.border
    val textColor = if (emphasized) palette.fg else palette.secondary
    Box(
        modifier = Modifier
            .clip(RoundedCornerShape(6.dp))
            .border(1.dp, borderColor, RoundedCornerShape(6.dp))
            .clickable(onClick = onClick)
            .padding(horizontal = 16.dp, vertical = 10.dp),
    ) {
        Text(
            text = label,
            fontFamily = JetBrainsMono,
            fontSize = 12.sp,
            color = textColor,
        )
    }
}

@Composable
private fun NowPlayingBlock(
    title: String,
    artist: String,
    positionMs: Long,
    durationMs: Long,
    isPlaying: Boolean,
    shuffle: Boolean,
    repeatMode: RepeatMode,
    primaryFont: FontFamily,
    fontSizeSp: Int,
    compact: Boolean,
    onSeek: (Long) -> Unit,
    onToggleShuffle: () -> Unit,
    onPrevious: () -> Unit,
    onSeekBack: () -> Unit,
    onTogglePlayPause: () -> Unit,
    onSeekForward: () -> Unit,
    onNext: () -> Unit,
    onCycleRepeat: () -> Unit,
) {
    val palette = LocalPlayerPalette.current
    var dragging by remember { mutableStateOf(false) }
    var dragFraction by remember { mutableFloatStateOf(0f) }

    val liveFraction = if (durationMs > 0L) {
        (positionMs.toFloat() / durationMs.toFloat()).coerceIn(0f, 1f)
    } else {
        0f
    }
    val shownFraction = if (dragging) dragFraction else liveFraction
    val shownPosMs = if (dragging) (dragFraction * durationMs).toLong() else positionMs

    Column(
        modifier = Modifier.fillMaxWidth(),
        horizontalAlignment = Alignment.CenterHorizontally,
    ) {
        // Strictly text-only Track Name & Artist (zero album art)
        Text(
            text = title,
            fontFamily = primaryFont,
            fontWeight = FontWeight.Bold,
            fontSize = (fontSizeSp + if (compact) 4 else 7).sp,
            lineHeight = (fontSizeSp + if (compact) 10 else 14).sp,
            color = palette.fg,
            textAlign = TextAlign.Center,
            maxLines = 2,
            overflow = TextOverflow.Ellipsis,
            modifier = Modifier.fillMaxWidth(),
        )
        Spacer(modifier = Modifier.height(4.dp))
        Text(
            text = artist,
            fontFamily = primaryFont,
            fontWeight = FontWeight.Normal,
            fontSize = fontSizeSp.sp,
            color = palette.secondary,
            textAlign = TextAlign.Center,
            maxLines = 1,
            overflow = TextOverflow.Ellipsis,
            modifier = Modifier.fillMaxWidth(),
        )

        Spacer(modifier = Modifier.height(if (compact) 14.dp else 26.dp))

        // Razor-thin 2dp flat progress bar (zero visible thumb/knob) inside 24dp touch hitbox
        RazorThinProgressBar(
            fraction = shownFraction,
            enabled = durationMs > 0L,
            onDragStart = { f ->
                dragging = true
                dragFraction = f
            },
            onDragMove = { f ->
                dragFraction = f
            },
            onDragEnd = { f ->
                dragging = false
                if (durationMs > 0L) onSeek((f * durationMs).toLong())
            },
            onTapSeek = { f ->
                if (durationMs > 0L) onSeek((f * durationMs).toLong())
            },
        )

        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Text(
                text = PlayerFormatting.formatMmSs(shownPosMs),
                fontFamily = JetBrainsMono,
                fontSize = 11.sp,
                color = palette.meta,
                style = TextStyle(fontFeatureSettings = "tnum"),
            )
            Text(
                text = if (durationMs > 0L) PlayerFormatting.formatMmSs(durationMs) else "--:--",
                fontFamily = JetBrainsMono,
                fontSize = 11.sp,
                color = palette.meta,
                style = TextStyle(fontFeatureSettings = "tnum"),
            )
        }

        Spacer(modifier = Modifier.height(if (compact) 10.dp else 20.dp))

        // Flat minimalist transport row (no bloated FAB circle)
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.SpaceEvenly,
            verticalAlignment = Alignment.CenterVertically,
        ) {
            TransportButton(
                icon = Icons.Rounded.Shuffle,
                contentDescription = "Toggle shuffle",
                tint = if (shuffle) palette.fg else palette.meta,
                iconSizeDp = 19,
                onClick = onToggleShuffle,
            )
            TransportButton(
                icon = Icons.Rounded.SkipPrevious,
                contentDescription = "Previous track",
                tint = palette.fg,
                iconSizeDp = 24,
                onClick = onPrevious,
            )
            TransportButton(
                icon = Icons.Rounded.Replay5,
                contentDescription = "Seek back 5 seconds",
                tint = palette.secondary,
                iconSizeDp = 20,
                onClick = onSeekBack,
            )
            TransportButton(
                icon = if (isPlaying) Icons.Rounded.Pause else Icons.Rounded.PlayArrow,
                contentDescription = if (isPlaying) "Pause" else "Play",
                tint = palette.active,
                iconSizeDp = 34,
                hitSizeDp = 48,
                onClick = onTogglePlayPause,
            )
            TransportButton(
                icon = Icons.Rounded.Forward5,
                contentDescription = "Seek forward 5 seconds",
                tint = palette.secondary,
                iconSizeDp = 20,
                onClick = onSeekForward,
            )
            TransportButton(
                icon = Icons.Rounded.SkipNext,
                contentDescription = "Next track",
                tint = palette.fg,
                iconSizeDp = 24,
                onClick = onNext,
            )
            TransportButton(
                icon = if (repeatMode == RepeatMode.ONE) Icons.Rounded.RepeatOne else Icons.Rounded.Repeat,
                contentDescription = "Cycle repeat mode",
                tint = if (repeatMode == RepeatMode.OFF) palette.meta else palette.fg,
                iconSizeDp = 19,
                onClick = onCycleRepeat,
            )
        }
    }
}

@Composable
private fun TransportButton(
    icon: ImageVector,
    contentDescription: String,
    tint: Color,
    iconSizeDp: Int,
    hitSizeDp: Int = 42,
    onClick: () -> Unit,
) {
    Box(
        modifier = Modifier
            .size(hitSizeDp.dp)
            .clip(RoundedCornerShape(8.dp))
            .clickable(onClick = onClick),
        contentAlignment = Alignment.Center,
    ) {
        Icon(
            imageVector = icon,
            contentDescription = contentDescription,
            tint = tint,
            modifier = Modifier.size(iconSizeDp.dp),
        )
    }
}

@Composable
private fun RazorThinProgressBar(
    fraction: Float,
    enabled: Boolean,
    onDragStart: (Float) -> Unit,
    onDragMove: (Float) -> Unit,
    onDragEnd: (Float) -> Unit,
    onTapSeek: (Float) -> Unit,
) {
    val palette = LocalPlayerPalette.current
    var widthPx by remember { mutableIntStateOf(1) }
    var latestDragFraction by remember { mutableFloatStateOf(fraction) }

    Box(
        modifier = Modifier
            .fillMaxWidth()
            .height(24.dp)
            .onSizeChanged { widthPx = it.width.coerceAtLeast(1) }
            .pointerInput(enabled) {
                if (!enabled) return@pointerInput
                detectTapGestures { offset ->
                    val f = (offset.x / widthPx.toFloat()).coerceIn(0f, 1f)
                    onTapSeek(f)
                }
            }
            .pointerInput(enabled) {
                if (!enabled) return@pointerInput
                detectHorizontalDragGestures(
                    onDragStart = { offset ->
                        val f = (offset.x / widthPx.toFloat()).coerceIn(0f, 1f)
                        latestDragFraction = f
                        onDragStart(f)
                    },
                    onHorizontalDrag = { change, _ ->
                        change.consume()
                        val f = (change.position.x / widthPx.toFloat()).coerceIn(0f, 1f)
                        latestDragFraction = f
                        onDragMove(f)
                    },
                    onDragEnd = { onDragEnd(latestDragFraction) },
                    onDragCancel = { onDragEnd(latestDragFraction) },
                )
            },
        contentAlignment = Alignment.Center,
    ) {
        Canvas(
            modifier = Modifier
                .fillMaxWidth()
                .height(2.dp),
        ) {
            val y = size.height / 2f
            drawLine(
                color = palette.border,
                start = Offset(0f, y),
                end = Offset(size.width, y),
                strokeWidth = size.height,
            )
            val fillWidth = (size.width * fraction.coerceIn(0f, 1f))
            if (fillWidth > 0f) {
                drawLine(
                    color = palette.fg,
                    start = Offset(0f, y),
                    end = Offset(fillWidth, y),
                    strokeWidth = size.height,
                )
            }
        }
    }
}

@OptIn(ExperimentalFoundationApi::class)
@Composable
private fun PlaylistTable(
    tracks: List<Track>,
    currentIndex: Int,
    primaryFont: FontFamily,
    fontSizeSp: Int,
    modifier: Modifier = Modifier,
    onSelectTrack: (Int) -> Unit,
    onMoveUp: (Int) -> Unit,
    onMoveDown: (Int) -> Unit,
    onRemove: (Int) -> Unit,
) {
    val palette = LocalPlayerPalette.current
    val listState = rememberLazyListState()

    LaunchedEffect(currentIndex) {
        if (currentIndex in tracks.indices) {
            val visible = listState.layoutInfo.visibleItemsInfo
            val isVisible = visible.any { it.index == currentIndex }
            if (!isVisible) {
                listState.animateScrollToItem((currentIndex - 2).coerceAtLeast(0))
            }
        }
    }

    Column(modifier = modifier) {
        // Pixel-aligned 4-column table header: #, Title, Artist, Time
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(vertical = 8.dp, horizontal = 6.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text(
                text = "#",
                fontFamily = JetBrainsMono,
                fontSize = 10.5.sp,
                color = palette.meta,
                modifier = Modifier.width(36.dp),
            )
            Text(
                text = "TITLE",
                fontFamily = JetBrainsMono,
                fontSize = 10.5.sp,
                color = palette.meta,
                modifier = Modifier
                    .weight(0.58f)
                    .padding(end = 8.dp),
            )
            Text(
                text = "ARTIST",
                fontFamily = JetBrainsMono,
                fontSize = 10.5.sp,
                color = palette.meta,
                modifier = Modifier
                    .weight(0.42f)
                    .padding(end = 8.dp),
            )
            Text(
                text = "TIME",
                fontFamily = JetBrainsMono,
                fontSize = 10.5.sp,
                color = palette.meta,
                textAlign = TextAlign.End,
                modifier = Modifier.width(46.dp),
            )
        }
        HorizontalDivider(thickness = 1.dp, color = palette.border.copy(alpha = 0.6f))

        LazyColumn(
            state = listState,
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth(),
            contentPadding = PaddingValues(vertical = 4.dp),
        ) {
            itemsIndexed(
                items = tracks,
                key = { index, track -> "${index}_${track.uri}" },
            ) { index, track ->
                val isCurrent = index == currentIndex
                var menuExpanded by remember { mutableStateOf(false) }

                Box(modifier = Modifier.fillMaxWidth()) {
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .clip(RoundedCornerShape(4.dp))
                            .background(if (isCurrent) palette.selBg else Color.Transparent)
                            .combinedClickable(
                                onClick = { onSelectTrack(index) },
                                onLongClick = { menuExpanded = true },
                            )
                            .padding(vertical = 9.dp, horizontal = 6.dp),
                        verticalAlignment = Alignment.CenterVertically,
                    ) {
                        val idxText = if (isCurrent) {
                            "▸" + String.format(Locale.US, "%02d", index + 1)
                        } else {
                            String.format(Locale.US, "%02d", index + 1)
                        }
                        Text(
                            text = idxText,
                            fontFamily = JetBrainsMono,
                            fontSize = (fontSizeSp - 2).coerceAtLeast(10).sp,
                            color = if (isCurrent) palette.selFg else palette.meta,
                            style = TextStyle(fontFeatureSettings = "tnum"),
                            maxLines = 1,
                            modifier = Modifier.width(36.dp),
                        )
                        Text(
                            text = track.title,
                            fontFamily = primaryFont,
                            fontWeight = if (isCurrent) FontWeight.SemiBold else FontWeight.Normal,
                            fontSize = (fontSizeSp - 1).coerceAtLeast(11).sp,
                            color = if (isCurrent) palette.selFg else palette.fg,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis,
                            modifier = Modifier
                                .weight(0.58f)
                                .padding(end = 8.dp),
                        )
                        Text(
                            text = track.artist,
                            fontFamily = primaryFont,
                            fontSize = (fontSizeSp - 2).coerceAtLeast(10).sp,
                            color = if (isCurrent) palette.selFg.copy(alpha = 0.85f) else palette.secondary,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis,
                            modifier = Modifier
                                .weight(0.42f)
                                .padding(end = 8.dp),
                        )
                        Text(
                            text = if (track.durationMs > 0L) {
                                PlayerFormatting.formatMmSs(track.durationMs)
                            } else {
                                "--:--"
                            },
                            fontFamily = JetBrainsMono,
                            fontSize = (fontSizeSp - 2).coerceAtLeast(10).sp,
                            color = if (isCurrent) palette.selFg.copy(alpha = 0.9f) else palette.meta,
                            textAlign = TextAlign.End,
                            style = TextStyle(fontFeatureSettings = "tnum"),
                            maxLines = 1,
                            modifier = Modifier.width(46.dp),
                        )
                    }

                    DropdownMenu(
                        expanded = menuExpanded,
                        onDismissRequest = { menuExpanded = false },
                        containerColor = palette.surface,
                    ) {
                        DropdownMenuItem(
                            text = { Text("Play now", color = palette.fg, fontSize = 13.sp) },
                            onClick = {
                                menuExpanded = false
                                onSelectTrack(index)
                            },
                        )
                        if (index > 0) {
                            DropdownMenuItem(
                                text = { Text("Move up", color = palette.fg, fontSize = 13.sp) },
                                onClick = {
                                    menuExpanded = false
                                    onMoveUp(index)
                                },
                            )
                        }
                        if (index < tracks.lastIndex) {
                            DropdownMenuItem(
                                text = { Text("Move down", color = palette.fg, fontSize = 13.sp) },
                                onClick = {
                                    menuExpanded = false
                                    onMoveDown(index)
                                },
                            )
                        }
                        DropdownMenuItem(
                            text = { Text("Remove from queue", color = palette.error, fontSize = 13.sp) },
                            onClick = {
                                menuExpanded = false
                                onRemove(index)
                            },
                        )
                    }
                }
            }
        }
    }
}

@Composable
private fun BottomTelemetryBar(
    state: MusicPlayerUiState,
    onUndo: () -> Unit,
    onSavePlaylist: () -> Unit,
) {
    val palette = LocalPlayerPalette.current
    val pb = state.playback

    val leftText = when {
        state.isScanning -> "scanning..."
        state.undoAction != null -> state.undoAction.label
        state.transientStatus != null -> state.transientStatus
        pb.tracks.isEmpty() -> "ready"
        else -> buildString {
            append(
                when {
                    pb.isPlaying -> "playing"
                    pb.isPaused -> "paused"
                    else -> "stopped"
                }
            )
            if (pb.currentIndex >= 0) {
                append(
                    String.format(
                        Locale.US,
                        " · %02d/%02d",
                        pb.currentIndex + 1,
                        pb.tracks.size,
                    )
                )
            }
            if (pb.shuffle) append(" · shuffle")
            if (pb.repeatMode != RepeatMode.OFF) {
                append(" · repeat ${pb.repeatMode.label.lowercase()}")
            }
            when (pb.sleepTimer.mode) {
                SleepTimerMode.COUNTDOWN -> append(" · sleep ${PlayerFormatting.formatSleepCountdown(pb.sleepTimer.remainingMs)}")
                SleepTimerMode.END_OF_TRACK -> append(" · sleep end")
                SleepTimerMode.OFF -> Unit
            }
        }
    }

    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(top = 6.dp, bottom = 10.dp),
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.SpaceBetween,
    ) {
        Text(
            text = leftText,
            fontFamily = JetBrainsMono,
            fontSize = 11.sp,
            color = palette.meta,
            maxLines = 1,
            overflow = TextOverflow.Ellipsis,
            modifier = Modifier.weight(1f),
        )
        Spacer(modifier = Modifier.width(12.dp))
        when {
            state.undoAction != null -> {
                Text(
                    text = "undo",
                    fontFamily = JetBrainsMono,
                    fontWeight = FontWeight.SemiBold,
                    fontSize = 11.sp,
                    color = palette.fg,
                    modifier = Modifier
                        .clip(RoundedCornerShape(4.dp))
                        .clickable(onClick = onUndo)
                        .padding(horizontal = 6.dp, vertical = 2.dp),
                )
            }
            pb.tracks.isNotEmpty() && (state.activePlaylistId == null || state.playlistModified) -> {
                Text(
                    text = "save",
                    fontFamily = JetBrainsMono,
                    fontSize = 11.sp,
                    color = palette.secondary,
                    modifier = Modifier
                        .clip(RoundedCornerShape(4.dp))
                        .clickable(onClick = onSavePlaylist)
                        .padding(horizontal = 6.dp, vertical = 2.dp),
                )
            }
            pb.tracks.isNotEmpty() -> {
                Text(
                    text = "${pb.tracks.size} tracks",
                    fontFamily = JetBrainsMono,
                    fontSize = 11.sp,
                    color = palette.meta,
                )
            }
        }
    }
}

// ---------------------------------------------------------------------------
// Sheet 1: Track Switcher / Live Queue Search
// ---------------------------------------------------------------------------
@Composable
private fun TrackSwitcherSheet(
    tracks: List<Track>,
    currentIndex: Int,
    primaryFont: FontFamily,
    onSelect: (Int) -> Unit,
    onMoveUp: (Int) -> Unit,
    onMoveDown: (Int) -> Unit,
    onRemove: (Int) -> Unit,
) {
    val palette = LocalPlayerPalette.current
    var query by remember { mutableStateOf("") }
    val filtered = remember(tracks, query) {
        val q = query.trim().lowercase(Locale.ROOT)
        tracks.mapIndexedNotNull { idx, t ->
            if (q.isEmpty() ||
                t.title.lowercase(Locale.ROOT).contains(q) ||
                t.artist.lowercase(Locale.ROOT).contains(q)
            ) {
                idx to t
            } else null
        }
    }

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 24.dp)
            .padding(bottom = 24.dp),
    ) {
        Text(
            text = "queue (${tracks.size})",
            fontFamily = JetBrainsMono,
            fontSize = 12.sp,
            color = palette.meta,
        )
        Spacer(modifier = Modifier.height(10.dp))
        MinimalSearchField(
            value = query,
            onValueChange = { query = it },
            placeholder = "filter by title or artist...",
        )
        Spacer(modifier = Modifier.height(12.dp))

        if (filtered.isEmpty()) {
            Text(
                text = "no matching tracks",
                fontFamily = JetBrainsMono,
                fontSize = 12.sp,
                color = palette.meta,
                modifier = Modifier.padding(vertical = 24.dp),
            )
        } else {
            LazyColumn(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(360.dp),
            ) {
                itemsIndexed(
                    items = filtered,
                    key = { _, pair -> "${pair.first}_${pair.second.uri}" },
                ) { _, (origIdx, track) ->
                    val isCurrent = origIdx == currentIndex
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .clip(RoundedCornerShape(4.dp))
                            .background(if (isCurrent) palette.selBg else Color.Transparent)
                            .clickable { onSelect(origIdx) }
                            .padding(vertical = 8.dp, horizontal = 6.dp),
                        verticalAlignment = Alignment.CenterVertically,
                    ) {
                        Column(modifier = Modifier.weight(1f)) {
                            Text(
                                text = track.title,
                                fontFamily = primaryFont,
                                fontSize = 13.5.sp,
                                fontWeight = if (isCurrent) FontWeight.SemiBold else FontWeight.Normal,
                                color = if (isCurrent) palette.selFg else palette.fg,
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis,
                            )
                            Text(
                                text = "${track.artist} · ${
                                    if (track.durationMs > 0L) PlayerFormatting.formatMmSs(track.durationMs) else "--:--"
                                }",
                                fontFamily = JetBrainsMono,
                                fontSize = 11.sp,
                                color = if (isCurrent) palette.selFg.copy(alpha = 0.8f) else palette.meta,
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis,
                            )
                        }
                        if (query.isBlank()) {
                            SmallSheetIcon(
                                icon = Icons.Rounded.ArrowUpward,
                                contentDescription = "Move up",
                                tint = if (origIdx > 0) palette.secondary else palette.meta.copy(alpha = 0.3f),
                                onClick = { onMoveUp(origIdx) },
                            )
                            SmallSheetIcon(
                                icon = Icons.Rounded.ArrowDownward,
                                contentDescription = "Move down",
                                tint = if (origIdx < tracks.lastIndex) palette.secondary else palette.meta.copy(alpha = 0.3f),
                                onClick = { onMoveDown(origIdx) },
                            )
                        }
                        SmallSheetIcon(
                            icon = Icons.Rounded.DeleteOutline,
                            contentDescription = "Remove track",
                            tint = palette.meta,
                            onClick = { onRemove(origIdx) },
                        )
                    }
                }
            }
        }
    }
}

// ---------------------------------------------------------------------------
// Sheet 2: Saved Playlists Library
// ---------------------------------------------------------------------------
@Composable
private fun SavedPlaylistsSheet(
    playlists: List<SavedPlaylist>,
    activePlaylistId: Long?,
    hasCurrentTracks: Boolean,
    primaryFont: FontFamily,
    onSaveCurrent: () -> Unit,
    onImportM3u: () -> Unit,
    onLoad: (SavedPlaylist) -> Unit,
    onTogglePin: (SavedPlaylist) -> Unit,
    onExport: (SavedPlaylist) -> Unit,
    onDelete: (SavedPlaylist) -> Unit,
) {
    val palette = LocalPlayerPalette.current
    var query by remember { mutableStateOf("") }
    val filtered = remember(playlists, query) {
        val q = query.trim().lowercase(Locale.ROOT)
        if (q.isEmpty()) playlists
        else playlists.filter { it.name.lowercase(Locale.ROOT).contains(q) }
    }

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 24.dp)
            .padding(bottom = 24.dp),
    ) {
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Text(
                text = "playlists (${playlists.size})",
                fontFamily = JetBrainsMono,
                fontSize = 12.sp,
                color = palette.meta,
            )
            Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                Text(
                    text = "import .m3u8",
                    fontFamily = JetBrainsMono,
                    fontSize = 11.5.sp,
                    color = palette.secondary,
                    modifier = Modifier
                        .clip(RoundedCornerShape(4.dp))
                        .clickable(onClick = onImportM3u)
                        .padding(horizontal = 6.dp, vertical = 4.dp),
                )
                if (hasCurrentTracks) {
                    Text(
                        text = "+ save current",
                        fontFamily = JetBrainsMono,
                        fontWeight = FontWeight.Medium,
                        fontSize = 11.5.sp,
                        color = palette.fg,
                        modifier = Modifier
                            .clip(RoundedCornerShape(4.dp))
                            .clickable(onClick = onSaveCurrent)
                            .padding(horizontal = 6.dp, vertical = 4.dp),
                    )
                }
            }
        }
        Spacer(modifier = Modifier.height(10.dp))
        MinimalSearchField(
            value = query,
            onValueChange = { query = it },
            placeholder = "search saved playlists...",
        )
        Spacer(modifier = Modifier.height(12.dp))

        if (filtered.isEmpty()) {
            Text(
                text = if (playlists.isEmpty()) "no saved playlists yet" else "no matching playlists",
                fontFamily = JetBrainsMono,
                fontSize = 12.sp,
                color = palette.meta,
                modifier = Modifier.padding(vertical = 24.dp),
            )
        } else {
            LazyColumn(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(340.dp),
            ) {
                itemsIndexed(filtered, key = { _, pl -> pl.id }) { _, pl ->
                    val isActive = pl.id == activePlaylistId
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .clip(RoundedCornerShape(4.dp))
                            .background(if (isActive) palette.selBg else Color.Transparent)
                            .clickable { onLoad(pl) }
                            .padding(vertical = 10.dp, horizontal = 8.dp),
                        verticalAlignment = Alignment.CenterVertically,
                    ) {
                        Column(modifier = Modifier.weight(1f)) {
                            Text(
                                text = (if (pl.isPinned) "★ " else "") + pl.name,
                                fontFamily = primaryFont,
                                fontSize = 14.sp,
                                fontWeight = if (isActive) FontWeight.SemiBold else FontWeight.Normal,
                                color = if (isActive) palette.selFg else palette.fg,
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis,
                            )
                            Text(
                                text = "${pl.trackCount} tracks · ${PlayerFormatting.formatTimestamp(pl.updatedAt)}",
                                fontFamily = JetBrainsMono,
                                fontSize = 11.sp,
                                color = if (isActive) palette.selFg.copy(alpha = 0.8f) else palette.meta,
                            )
                        }
                        SmallSheetIcon(
                            icon = Icons.Rounded.PushPin,
                            contentDescription = if (pl.isPinned) "Unpin" else "Pin",
                            tint = if (pl.isPinned) palette.fg else palette.meta,
                            onClick = { onTogglePin(pl) },
                        )
                        SmallSheetIcon(
                            icon = Icons.Rounded.FileUpload,
                            contentDescription = "Export .m3u8",
                            tint = palette.secondary,
                            onClick = { onExport(pl) },
                        )
                        SmallSheetIcon(
                            icon = Icons.Rounded.DeleteOutline,
                            contentDescription = "Delete playlist",
                            tint = palette.meta,
                            onClick = { onDelete(pl) },
                        )
                    }
                }
            }
        }
    }
}

// ---------------------------------------------------------------------------
// Sheet 3: Music Sources & Queue Actions
// ---------------------------------------------------------------------------
@Composable
private fun SourcesSheet(
    hasTracks: Boolean,
    lastFolderLabel: String,
    onPickFolder: () -> Unit,
    onScanDeviceMusic: () -> Unit,
    onPickFiles: () -> Unit,
    onImportM3u: () -> Unit,
    onExportM3u: () -> Unit,
    onSaveCurrent: () -> Unit,
    onClearQueue: () -> Unit,
) {
    val palette = LocalPlayerPalette.current
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 24.dp)
            .padding(bottom = 28.dp),
    ) {
        Text(
            text = "sources & queue",
            fontFamily = JetBrainsMono,
            fontSize = 12.sp,
            color = palette.meta,
        )
        Spacer(modifier = Modifier.height(10.dp))

        SheetActionRow(
            icon = Icons.Rounded.FolderOpen,
            title = "Open music folder",
            subtitle = if (lastFolderLabel.isNotBlank()) "last: $lastFolderLabel · recursive scan" else "recursive SAF folder scan",
            onClick = onPickFolder,
        )
        SheetActionRow(
            icon = Icons.Rounded.LibraryMusic,
            title = "Scan device music",
            subtitle = "instant MediaStore text index (mp3, flac, opus, ogg, m4a, wav)",
            onClick = onScanDeviceMusic,
        )
        SheetActionRow(
            icon = Icons.Rounded.Add,
            title = "Append audio files",
            subtitle = "add individual tracks to current queue",
            onClick = onPickFiles,
        )
        SheetActionRow(
            icon = Icons.Rounded.FileDownload,
            title = "Import .m3u / .m3u8 playlist",
            subtitle = "load external UTF-8 playlist file",
            onClick = onImportM3u,
        )

        if (hasTracks) {
            HorizontalDivider(
                modifier = Modifier.padding(vertical = 8.dp),
                thickness = 1.dp,
                color = palette.border,
            )
            SheetActionRow(
                icon = Icons.Rounded.BookmarkAdd,
                title = "Save queue to library",
                subtitle = "store playlist locally for instant recall",
                onClick = onSaveCurrent,
            )
            SheetActionRow(
                icon = Icons.Rounded.FileUpload,
                title = "Export queue as .m3u8",
                subtitle = "portable UTF-8 playlist file",
                onClick = onExportM3u,
            )
            SheetActionRow(
                icon = Icons.Rounded.DeleteOutline,
                title = "Clear queue",
                subtitle = "stop playback and empty track table",
                tint = palette.error,
                onClick = onClearQueue,
            )
        }
    }
}

@Composable
private fun SheetActionRow(
    icon: ImageVector,
    title: String,
    subtitle: String,
    tint: Color? = null,
    onClick: () -> Unit,
) {
    val palette = LocalPlayerPalette.current
    val mainColor = tint ?: palette.fg
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(6.dp))
            .clickable(onClick = onClick)
            .padding(vertical = 11.dp, horizontal = 4.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Icon(
            imageVector = icon,
            contentDescription = null,
            tint = mainColor,
            modifier = Modifier.size(20.dp),
        )
        Spacer(modifier = Modifier.width(14.dp))
        Column(modifier = Modifier.weight(1f)) {
            Text(
                text = title,
                fontSize = 14.sp,
                fontWeight = FontWeight.Medium,
                color = mainColor,
            )
            Text(
                text = subtitle,
                fontFamily = JetBrainsMono,
                fontSize = 11.sp,
                color = palette.meta,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis,
            )
        }
    }
}

@Composable
private fun HandoffWhisperBar(
    remote: RemotePlaybackState,
    onContinue: () -> Unit,
    onDismiss: () -> Unit,
) {
    val palette = LocalPlayerPalette.current
    val dev = remote.deviceName.ifBlank { "other device" }
    val title = remote.trackTitle.ifBlank { remote.trackName.ifBlank { "track" } }
    val pos = HandoffDecider.formatTime(remote.positionSec)

    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(vertical = 4.dp)
            .clip(RoundedCornerShape(6.dp))
            .background(palette.selBg)
            .clickable(onClick = onContinue)
            .padding(start = 12.dp, end = 6.dp, top = 8.dp, bottom = 8.dp),
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        Column(modifier = Modifier.weight(1f)) {
            Text(
                text = "continue from $dev · $pos",
                fontFamily = JetBrainsMono,
                fontSize = 11.sp,
                color = palette.selFg,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis,
            )
            Text(
                text = title,
                fontFamily = RobotoSans,
                fontSize = 12.5.sp,
                color = palette.selFg.copy(alpha = 0.82f),
                maxLines = 1,
                overflow = TextOverflow.Ellipsis,
            )
        }
        Box(
            modifier = Modifier
                .size(28.dp)
                .clip(RoundedCornerShape(4.dp))
                .clickable(onClick = onDismiss),
            contentAlignment = Alignment.Center,
        ) {
            Icon(
                imageVector = Icons.Rounded.Close,
                contentDescription = "Dismiss handoff",
                tint = palette.selFg.copy(alpha = 0.75f),
                modifier = Modifier.size(16.dp),
            )
        }
    }
}

// ---------------------------------------------------------------------------
// Sheet 3b: Sleep Timer
// ---------------------------------------------------------------------------
@Composable
private fun SleepTimerSheet(
    sleepTimer: SleepTimerState,
    hasTracks: Boolean,
    onStartMinutes: (Int) -> Unit,
    onExtendMinutes: (Int) -> Unit,
    onStartEndOfTrack: () -> Unit,
    onToggleFadeOut: (Boolean) -> Unit,
    onCancel: () -> Unit,
) {
    val palette = LocalPlayerPalette.current
    var customMinutesText by remember { mutableStateOf("") }
    val customMinutes = customMinutesText.toIntOrNull()?.takeIf { it in 1..SleepTimerMath.MAX_CUSTOM_MINUTES }

    val statusText = when (sleepTimer.mode) {
        SleepTimerMode.COUNTDOWN -> PlayerFormatting.formatSleepCountdown(sleepTimer.remainingMs)
        SleepTimerMode.END_OF_TRACK -> "end of track"
        SleepTimerMode.OFF -> "off"
    }

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .verticalScroll(rememberScrollState())
            .padding(horizontal = 24.dp)
            .padding(bottom = 28.dp),
    ) {
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Text(
                text = "sleep timer",
                fontFamily = JetBrainsMono,
                fontSize = 12.sp,
                color = palette.meta,
            )
            Text(
                text = statusText,
                fontFamily = JetBrainsMono,
                fontWeight = if (sleepTimer.isActive) FontWeight.SemiBold else FontWeight.Normal,
                fontSize = 12.sp,
                color = if (sleepTimer.isActive) palette.fg else palette.meta,
                style = TextStyle(fontFeatureSettings = "tnum"),
            )
        }

        if (sleepTimer.isActive) {
            Spacer(modifier = Modifier.height(12.dp))
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(8.dp),
            ) {
                Box(
                    modifier = Modifier
                        .weight(1f)
                        .clip(RoundedCornerShape(6.dp))
                        .background(palette.surfaceVariant)
                        .clickable { onExtendMinutes(5) }
                        .padding(vertical = 10.dp),
                    contentAlignment = Alignment.Center,
                ) {
                    Text(
                        text = "+5m",
                        fontFamily = JetBrainsMono,
                        fontSize = 12.sp,
                        color = palette.fg,
                    )
                }
                Box(
                    modifier = Modifier
                        .weight(1f)
                        .clip(RoundedCornerShape(6.dp))
                        .background(palette.surfaceVariant)
                        .clickable { onExtendMinutes(15) }
                        .padding(vertical = 10.dp),
                    contentAlignment = Alignment.Center,
                ) {
                    Text(
                        text = "+15m",
                        fontFamily = JetBrainsMono,
                        fontSize = 12.sp,
                        color = palette.fg,
                    )
                }
                Box(
                    modifier = Modifier
                        .weight(1f)
                        .clip(RoundedCornerShape(6.dp))
                        .background(palette.surfaceVariant)
                        .clickable(onClick = onCancel)
                        .padding(vertical = 10.dp),
                    contentAlignment = Alignment.Center,
                ) {
                    Text(
                        text = "Cancel",
                        fontFamily = JetBrainsMono,
                        fontSize = 12.sp,
                        color = palette.error,
                    )
                }
            }
        }

        Spacer(modifier = Modifier.height(14.dp))

        val presetRows = listOf(
            listOf(5, 10, 15, 30),
            listOf(45, 60, 90, 120),
        )
        for (row in presetRows) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(8.dp),
            ) {
                for (mins in row) {
                    val label = if (mins >= 60 && mins % 60 == 0) "${mins / 60}h" else "${mins}m"
                    Box(
                        modifier = Modifier
                            .weight(1f)
                            .clip(RoundedCornerShape(6.dp))
                            .background(palette.surfaceVariant)
                            .clickable { onStartMinutes(mins) }
                            .padding(vertical = 11.dp),
                        contentAlignment = Alignment.Center,
                    ) {
                        Text(
                            text = label,
                            fontFamily = JetBrainsMono,
                            fontSize = 12.sp,
                            color = palette.fg,
                        )
                    }
                }
            }
            Spacer(modifier = Modifier.height(8.dp))
        }

        if (hasTracks) {
            val endSelected = sleepTimer.mode == SleepTimerMode.END_OF_TRACK
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .clip(RoundedCornerShape(6.dp))
                    .background(if (endSelected) palette.selBg else palette.surfaceVariant)
                    .clickable(onClick = onStartEndOfTrack)
                    .padding(horizontal = 14.dp, vertical = 12.dp),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.SpaceBetween,
            ) {
                Column(modifier = Modifier.weight(1f)) {
                    Text(
                        text = "End of current track",
                        fontSize = 13.5.sp,
                        fontWeight = FontWeight.Medium,
                        color = if (endSelected) palette.selFg else palette.fg,
                    )
                    Text(
                        text = "pause automatically when this song finishes",
                        fontFamily = JetBrainsMono,
                        fontSize = 11.sp,
                        color = if (endSelected) palette.selFg.copy(alpha = 0.8f) else palette.meta,
                    )
                }
                Icon(
                    imageVector = Icons.Rounded.Bedtime,
                    contentDescription = null,
                    tint = if (endSelected) palette.selFg else palette.secondary,
                    modifier = Modifier.size(18.dp),
                )
            }
            Spacer(modifier = Modifier.height(12.dp))
        }

        // Custom duration input
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            Box(
                modifier = Modifier
                    .weight(1f)
                    .clip(RoundedCornerShape(6.dp))
                    .background(palette.surfaceVariant)
                    .padding(horizontal = 12.dp, vertical = 10.dp),
            ) {
                if (customMinutesText.isEmpty()) {
                    Text(
                        text = "custom minutes (1–480)",
                        fontFamily = JetBrainsMono,
                        fontSize = 12.sp,
                        color = palette.meta,
                    )
                }
                BasicTextField(
                    value = customMinutesText,
                    onValueChange = { raw ->
                        customMinutesText = raw.filter { it.isDigit() }.take(3)
                    },
                    singleLine = true,
                    keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number),
                    textStyle = TextStyle(
                        fontFamily = JetBrainsMono,
                        fontSize = 12.sp,
                        color = palette.fg,
                    ),
                    cursorBrush = SolidColor(palette.fg),
                    modifier = Modifier.fillMaxWidth(),
                )
            }
            Box(
                modifier = Modifier
                    .clip(RoundedCornerShape(6.dp))
                    .background(if (customMinutes != null) palette.selBg else palette.surfaceVariant)
                    .clickable(enabled = customMinutes != null) {
                        customMinutes?.let { onStartMinutes(it) }
                    }
                    .padding(horizontal = 16.dp, vertical = 10.dp),
            ) {
                Text(
                    text = "Set",
                    fontFamily = JetBrainsMono,
                    fontSize = 12.sp,
                    color = if (customMinutes != null) palette.selFg else palette.meta,
                )
            }
        }

        HorizontalDivider(
            modifier = Modifier.padding(vertical = 16.dp),
            thickness = 1.dp,
            color = palette.border,
        )

        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Column(modifier = Modifier.weight(1f)) {
                Text(text = "Fade out audio", fontSize = 13.5.sp, color = palette.fg)
                Text(
                    text = "gentle 10s volume fade before pausing",
                    fontFamily = JetBrainsMono,
                    fontSize = 11.sp,
                    color = palette.meta,
                )
            }
            SegmentedChip(
                label = if (sleepTimer.fadeOutEnabled) "On" else "Off",
                selected = sleepTimer.fadeOutEnabled,
                onClick = { onToggleFadeOut(!sleepTimer.fadeOutEnabled) },
            )
        }
    }
}

// ---------------------------------------------------------------------------
// Sheet 4: Appearance, Cross-Device Handoff & Keyboard Shortcuts
// ---------------------------------------------------------------------------
@Composable
private fun AppearanceSettingsSheet(
    prefs: PlayerPreferences,
    handoffConnected: Boolean,
    onSelectTheme: (AppThemeMode) -> Unit,
    onToggleMono: () -> Unit,
    onAdjustFont: (Int) -> Unit,
    onResetFont: () -> Unit,
    onTogglePlaylist: () -> Unit,
    onSaveHandoff: (serverUrl: String, token: String, deviceName: String) -> Unit,
) {
    val palette = LocalPlayerPalette.current
    var srvUrl by remember(prefs.handoffServerUrl) { mutableStateOf(prefs.handoffServerUrl) }
    var srvToken by remember(prefs.handoffServerToken) { mutableStateOf(prefs.handoffServerToken) }
    var devName by remember(prefs.handoffDeviceName) { mutableStateOf(prefs.handoffDeviceName) }

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .verticalScroll(rememberScrollState())
            .padding(horizontal = 24.dp)
            .padding(bottom = 28.dp),
    ) {
        Text(
            text = "appearance",
            fontFamily = JetBrainsMono,
            fontSize = 12.sp,
            color = palette.meta,
        )
        Spacer(modifier = Modifier.height(10.dp))

        // Theme Mode 4-option strip
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            for (mode in AppThemeMode.entries) {
                val selected = prefs.themeMode == mode
                Box(
                    modifier = Modifier
                        .weight(1f)
                        .clip(RoundedCornerShape(6.dp))
                        .background(if (selected) palette.selBg else palette.surfaceVariant)
                        .clickable { onSelectTheme(mode) }
                        .padding(vertical = 10.dp),
                    contentAlignment = Alignment.Center,
                ) {
                    Text(
                        text = mode.label,
                        fontFamily = JetBrainsMono,
                        fontSize = 11.sp,
                        color = if (selected) palette.selFg else palette.secondary,
                        maxLines = 1,
                    )
                }
            }
        }

        Spacer(modifier = Modifier.height(16.dp))

        // Font Family Toggle
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Text(text = "Typography", fontSize = 14.sp, color = palette.fg)
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                SegmentedChip(
                    label = "Sans",
                    selected = !prefs.useMonospacePrimary,
                    onClick = { if (prefs.useMonospacePrimary) onToggleMono() },
                )
                SegmentedChip(
                    label = "Mono",
                    selected = prefs.useMonospacePrimary,
                    onClick = { if (!prefs.useMonospacePrimary) onToggleMono() },
                )
            }
        }

        Spacer(modifier = Modifier.height(14.dp))

        // Font Size Stepper
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Text(text = "Font size", fontSize = 14.sp, color = palette.fg)
            Row(
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(8.dp),
            ) {
                SegmentedChip(label = "−", selected = false, onClick = { onAdjustFont(-1) })
                Text(
                    text = "${prefs.fontSizeSp}sp",
                    fontFamily = JetBrainsMono,
                    fontSize = 12.sp,
                    color = palette.fg,
                    modifier = Modifier
                        .clip(RoundedCornerShape(4.dp))
                        .clickable(onClick = onResetFont)
                        .padding(horizontal = 6.dp, vertical = 4.dp),
                )
                SegmentedChip(label = "+", selected = false, onClick = { onAdjustFont(1) })
            }
        }

        Spacer(modifier = Modifier.height(14.dp))

        // Playlist Table Visibility
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Text(text = "Playlist table (H)", fontSize = 14.sp, color = palette.fg)
            SegmentedChip(
                label = if (prefs.showPlaylist) "Shown" else "Hidden",
                selected = prefs.showPlaylist,
                onClick = onTogglePlaylist,
            )
        }

        HorizontalDivider(
            modifier = Modifier.padding(vertical = 18.dp),
            thickness = 1.dp,
            color = palette.border,
        )

        // Cross-Device Handoff (LAN server, offline-first)
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Text(
                text = "cross-device handoff",
                fontFamily = JetBrainsMono,
                fontSize = 12.sp,
                color = palette.meta,
            )
            val statusText = when {
                prefs.handoffServerUrl.isBlank() -> "off"
                handoffConnected -> "online"
                else -> "offline"
            }
            Text(
                text = statusText,
                fontFamily = JetBrainsMono,
                fontSize = 11.sp,
                color = if (handoffConnected) palette.fg else palette.meta,
            )
        }
        Spacer(modifier = Modifier.height(10.dp))

        MinimalSettingInput(
            value = srvUrl,
            onValueChange = { srvUrl = it },
            placeholder = "http://192.168.2.66:8082",
        )
        Spacer(modifier = Modifier.height(8.dp))
        MinimalSettingInput(
            value = srvToken,
            onValueChange = { srvToken = it },
            placeholder = "access token (optional)",
        )
        Spacer(modifier = Modifier.height(8.dp))
        MinimalSettingInput(
            value = devName,
            onValueChange = { devName = it },
            placeholder = "device name",
        )
        Spacer(modifier = Modifier.height(10.dp))
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            SegmentedChip(
                label = "Save",
                selected = true,
                onClick = { onSaveHandoff(srvUrl, srvToken, devName) },
            )
            if (prefs.handoffServerUrl.isNotBlank()) {
                SegmentedChip(
                    label = "Disable",
                    selected = false,
                    onClick = {
                        srvUrl = ""
                        srvToken = ""
                        onSaveHandoff("", "", devName)
                    },
                )
            }
        }

        HorizontalDivider(
            modifier = Modifier.padding(vertical = 18.dp),
            thickness = 1.dp,
            color = palette.border,
        )

        Text(
            text = "keyboard shortcuts",
            fontFamily = JetBrainsMono,
            fontSize = 12.sp,
            color = palette.meta,
        )
        Spacer(modifier = Modifier.height(10.dp))

        val shortcuts = listOf(
            "Space" to "Play / Pause",
            "← / →" to "Seek ±5s (Shift: ±15s)",
            "N / P / ↑ / ↓" to "Next / Previous track",
            "S / R" to "Shuffle / Cycle repeat",
            "H" to "Hide / Show playlist table",
            "T" to "Sleep timer",
            "Ctrl+H" to "Continue handoff from device",
            "L or /" to "Search queue switcher",
            "Ctrl+L" to "Saved playlists library",
            "Ctrl+S" to "Save current playlist",
            "Ctrl+Shift+D" to "Cycle theme mode",
            "Ctrl+M" to "Toggle Sans / Mono font",
            "Ctrl+= / − / 0" to "Adjust / Reset font size",
        )
        for ((key, desc) in shortcuts) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(vertical = 4.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
            ) {
                Text(
                    text = key,
                    fontFamily = JetBrainsMono,
                    fontSize = 11.5.sp,
                    color = palette.fg,
                )
                Text(
                    text = desc,
                    fontSize = 12.sp,
                    color = palette.secondary,
                )
            }
        }
    }
}

@Composable
private fun MinimalSettingInput(
    value: String,
    onValueChange: (String) -> Unit,
    placeholder: String,
) {
    val palette = LocalPlayerPalette.current
    Box(
        modifier = Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(6.dp))
            .background(palette.surfaceVariant)
            .padding(horizontal = 12.dp, vertical = 10.dp),
    ) {
        if (value.isEmpty()) {
            Text(
                text = placeholder,
                fontFamily = JetBrainsMono,
                fontSize = 12.sp,
                color = palette.meta,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis,
            )
        }
        BasicTextField(
            value = value,
            onValueChange = onValueChange,
            singleLine = true,
            textStyle = TextStyle(
                fontFamily = JetBrainsMono,
                fontSize = 12.sp,
                color = palette.fg,
            ),
            cursorBrush = SolidColor(palette.fg),
            modifier = Modifier.fillMaxWidth(),
        )
    }
}

@Composable
private fun SegmentedChip(
    label: String,
    selected: Boolean,
    onClick: () -> Unit,
) {
    val palette = LocalPlayerPalette.current
    Box(
        modifier = Modifier
            .clip(RoundedCornerShape(5.dp))
            .background(if (selected) palette.selBg else palette.surfaceVariant)
            .clickable(onClick = onClick)
            .padding(horizontal = 12.dp, vertical = 6.dp),
    ) {
        Text(
            text = label,
            fontFamily = JetBrainsMono,
            fontSize = 11.5.sp,
            color = if (selected) palette.selFg else palette.secondary,
        )
    }
}

@Composable
private fun MinimalSearchField(
    value: String,
    onValueChange: (String) -> Unit,
    placeholder: String,
) {
    val palette = LocalPlayerPalette.current
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(6.dp))
            .background(palette.surfaceVariant)
            .padding(horizontal = 12.dp, vertical = 10.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Icon(
            imageVector = Icons.Rounded.Search,
            contentDescription = null,
            tint = palette.meta,
            modifier = Modifier.size(16.dp),
        )
        Spacer(modifier = Modifier.width(8.dp))
        Box(modifier = Modifier.weight(1f)) {
            if (value.isEmpty()) {
                Text(
                    text = placeholder,
                    fontFamily = JetBrainsMono,
                    fontSize = 12.5.sp,
                    color = palette.meta,
                )
            }
            BasicTextField(
                value = value,
                onValueChange = onValueChange,
                singleLine = true,
                textStyle = TextStyle(
                    fontFamily = JetBrainsMono,
                    fontSize = 12.5.sp,
                    color = palette.fg,
                ),
                cursorBrush = SolidColor(palette.fg),
                modifier = Modifier.fillMaxWidth(),
            )
        }
        if (value.isNotEmpty()) {
            Icon(
                imageVector = Icons.Rounded.Close,
                contentDescription = "Clear search",
                tint = palette.meta,
                modifier = Modifier
                    .size(16.dp)
                    .clickable { onValueChange("") },
            )
        }
    }
}

@Composable
private fun SmallSheetIcon(
    icon: ImageVector,
    contentDescription: String,
    tint: Color,
    onClick: () -> Unit,
) {
    Box(
        modifier = Modifier
            .size(32.dp)
            .clip(RoundedCornerShape(4.dp))
            .clickable(onClick = onClick),
        contentAlignment = Alignment.Center,
    ) {
        Icon(
            imageVector = icon,
            contentDescription = contentDescription,
            tint = tint,
            modifier = Modifier.size(17.dp),
        )
    }
}

@Composable
private fun SavePlaylistDialog(
    initialName: String,
    isEditingExisting: Boolean,
    onDismiss: () -> Unit,
    onSave: (name: String, saveAsNew: Boolean) -> Unit,
) {
    val palette = LocalPlayerPalette.current
    var name by remember(initialName) { mutableStateOf(initialName) }

    AlertDialog(
        onDismissRequest = onDismiss,
        containerColor = palette.surface,
        titleContentColor = palette.fg,
        textContentColor = palette.secondary,
        title = {
            Text(
                text = if (isEditingExisting) "Save playlist" else "Save queue as playlist",
                fontSize = 16.sp,
                fontWeight = FontWeight.SemiBold,
            )
        },
        text = {
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .clip(RoundedCornerShape(6.dp))
                    .background(palette.surfaceVariant)
                    .padding(horizontal = 12.dp, vertical = 10.dp),
            ) {
                if (name.isEmpty()) {
                    Text(
                        text = "playlist name",
                        fontFamily = JetBrainsMono,
                        fontSize = 13.sp,
                        color = palette.meta,
                    )
                }
                BasicTextField(
                    value = name,
                    onValueChange = { name = it },
                    singleLine = true,
                    textStyle = TextStyle(
                        fontFamily = JetBrainsMono,
                        fontSize = 13.sp,
                        color = palette.fg,
                    ),
                    cursorBrush = SolidColor(palette.fg),
                    modifier = Modifier.fillMaxWidth(),
                )
            }
        },
        confirmButton = {
            TextButton(onClick = { onSave(name, false) }) {
                Text(
                    text = if (isEditingExisting) "Update" else "Save",
                    fontFamily = JetBrainsMono,
                    color = palette.fg,
                )
            }
        },
        dismissButton = {
            Row {
                if (isEditingExisting) {
                    TextButton(onClick = { onSave(name, true) }) {
                        Text(
                            text = "Save as new",
                            fontFamily = JetBrainsMono,
                            color = palette.secondary,
                        )
                    }
                }
                TextButton(onClick = onDismiss) {
                    Text(
                        text = "Cancel",
                        fontFamily = JetBrainsMono,
                        color = palette.meta,
                    )
                }
            }
        },
    )
}
