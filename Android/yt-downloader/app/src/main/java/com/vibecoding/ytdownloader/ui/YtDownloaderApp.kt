package com.vibecoding.ytdownloader.ui

import android.content.ClipboardManager
import android.content.Context
import android.net.Uri
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.outlined.Add
import androidx.compose.material.icons.outlined.ContentPaste
import androidx.compose.material.icons.outlined.DeleteOutline
import androidx.compose.material.icons.outlined.Edit
import androidx.compose.material.icons.outlined.FolderOpen
import androidx.compose.material.icons.outlined.PlayArrow
import androidx.compose.material.icons.outlined.Settings
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Checkbox
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.OutlinedTextFieldDefaults
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.vibecoding.ytdownloader.data.LogEntry
import com.vibecoding.ytdownloader.data.ManagedPlaylist
import com.vibecoding.ytdownloader.ui.theme.AppThemeMode
import com.vibecoding.ytdownloader.ui.theme.ConsoleDark
import com.vibecoding.ytdownloader.ui.theme.JetBrainsMono
import com.vibecoding.ytdownloader.ui.theme.WarnAmberDark
import com.vibecoding.ytdownloader.viewmodel.YtDownloaderViewModel
import com.vibecoding.ytdownloader.viewmodel.YtUiState

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun YtDownloaderApp(
    viewModel: YtDownloaderViewModel,
    onPickPhoneFolder: () -> Unit,
) {
    val state by viewModel.uiState.collectAsStateWithLifecycle()
    val playerState by viewModel.playerState.collectAsStateWithLifecycle()
    val snackbarHostState = remember { SnackbarHostState() }

    var selectedTab by remember { mutableIntStateOf(0) } // 0 = Download, 1 = Manage, 2 = Library
    var showSettingsSheet by remember { mutableStateOf(false) }
    var showNowPlayingSheet by remember { mutableStateOf(false) }
    var editingPlaylist by remember { mutableStateOf<ManagedPlaylist?>(null) }
    var showPlaylistSheet by remember { mutableStateOf(false) }
    var prefillPlaylistFromDownload by remember { mutableStateOf(false) }

    val hasMiniPlayer = playerState.currentTrack != null

    LaunchedEffect(state.snackbarMessage) {
        val msg = state.snackbarMessage
        if (!msg.isNullOrBlank()) {
            snackbarHostState.showSnackbar(msg)
            viewModel.clearSnackbar()
        }
    }

    Scaffold(
        modifier = Modifier.fillMaxSize(),
        containerColor = MaterialTheme.colorScheme.background,
        snackbarHost = { SnackbarHost(snackbarHostState) },
        topBar = {
            CompactTopBar(
                selectedTab = selectedTab,
                playlistCount = state.serverState.managedPlaylists.size,
                connected = state.connected,
                connectionLabel = state.connectionLabel,
                onSelectTab = { selectedTab = it },
                onOpenSettings = { showSettingsSheet = true },
            )
        },
        bottomBar = {
            if (hasMiniPlayer) {
                MiniPlayerBar(
                    playerState = playerState,
                    onTogglePlay = viewModel::togglePlayPause,
                    onNext = viewModel::skipNext,
                    onOpenSheet = { showNowPlayingSheet = true },
                )
            }
        },
    ) { innerPadding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
                .imePadding(),
        ) {
            if (state.prefs.serverUrl.isBlank()) {
                NoticeStrip(
                    text = "Set your headless server URL in Settings to enable LAN-first sync.",
                    actionLabel = "Settings",
                    onAction = { showSettingsSheet = true },
                )
            } else if (!state.serverState.ffmpegOk && state.connected) {
                NoticeStrip(
                    text = state.serverState.ffmpegMsg.ifBlank { "Server missing ffmpeg" },
                    actionLabel = null,
                    onAction = {},
                )
            }

            val remotePb = playerState.remotePlayback
            if (playerState.showHandoffBanner && remotePb != null) {
                HandoffBanner(
                    remote = remotePb,
                    onContinue = viewModel::continueFromHandoff,
                    onDismiss = viewModel::dismissHandoffBanner,
                )
            }

            when (selectedTab) {
                0 -> DownloadTab(
                    state = state,
                    hasBottomBar = hasMiniPlayer,
                    onUrlChange = viewModel::onUrlChange,
                    onServerDestChange = viewModel::onServerDestChange,
                    onFormatChange = viewModel::onFormatChange,
                    onPlaylistToggle = viewModel::onPlaylistToggle,
                    onNumberingToggle = viewModel::onNumberingToggle,
                    onSyncToggle = viewModel::onSyncToggle,
                    onSyncToPhone = viewModel::syncCurrentUrlToPhone,
                    onCancelPhoneSync = viewModel::cancelPhoneSync,
                    onDownloadOnServer = viewModel::startDownloadOnServer,
                    onCancelServer = viewModel::cancelServerDownload,
                    onClearLogs = viewModel::clearServerLogs,
                    onPickPhoneFolder = onPickPhoneFolder,
                    onWatchCurrent = {
                        editingPlaylist = null
                        prefillPlaylistFromDownload = true
                        showPlaylistSheet = true
                    },
                )
                1 -> ManageTab(
                    state = state,
                    hasBottomBar = hasMiniPlayer,
                    onSaveSchedule = viewModel::updateServerSchedule,
                    onSyncAllServer = { viewModel.syncManagedOnServer(allEnabled = true) },
                    onAddPlaylist = {
                        editingPlaylist = null
                        prefillPlaylistFromDownload = false
                        showPlaylistSheet = true
                    },
                    onEditPlaylist = { pl ->
                        editingPlaylist = pl
                        prefillPlaylistFromDownload = false
                        showPlaylistSheet = true
                    },
                    onToggleEnabled = viewModel::toggleManagedPlaylistEnabled,
                    onDeletePlaylist = viewModel::deleteManagedPlaylist,
                    onSyncPlaylistServer = { pl -> viewModel.syncManagedOnServer(playlistId = pl.id) },
                    onSyncPlaylistPhone = viewModel::syncManagedPlaylistToPhone,
                    onPlayPlaylist = viewModel::playManagedPlaylist,
                )
                else -> LibraryTab(
                    state = state,
                    playerState = playerState,
                    onPickPhoneFolder = onPickPhoneFolder,
                    onRefreshLocal = viewModel::refreshLocalLibrary,
                    onPlayLocalTrack = viewModel::playLocalTrack,
                    onPlayManagedPlaylist = viewModel::playManagedPlaylist,
                )
            }
        }
    }

    if (showNowPlayingSheet) {
        ModalBottomSheet(
            onDismissRequest = { showNowPlayingSheet = false },
            containerColor = MaterialTheme.colorScheme.surface,
        ) {
            NowPlayingSheetContent(
                playerState = playerState,
                onTogglePlay = viewModel::togglePlayPause,
                onPrev = viewModel::skipPrevious,
                onNext = viewModel::skipNext,
                onSeekTo = viewModel::seekTo,
                onToggleShuffle = viewModel::toggleShuffle,
                onCycleRepeat = viewModel::cycleRepeat,
                onSelectQueueIndex = viewModel::playQueueIndex,
            )
        }
    }

    if (showSettingsSheet) {
        ModalBottomSheet(
            onDismissRequest = { showSettingsSheet = false },
            containerColor = MaterialTheme.colorScheme.surface,
        ) {
            SettingsSheetContent(
                state = state,
                onSaveServer = { url, tok, devName ->
                    viewModel.saveServerConfig(url, tok, devName)
                    showSettingsSheet = false
                },
                onPickPhoneFolder = onPickPhoneFolder,
                onThemeSelect = viewModel::saveThemeMode,
            )
        }
    }

    if (showPlaylistSheet) {
        ModalBottomSheet(
            onDismissRequest = { showPlaylistSheet = false },
            containerColor = MaterialTheme.colorScheme.surface,
        ) {
            PlaylistEditSheetContent(
                existing = editingPlaylist,
                state = state,
                prefillFromDownload = prefillPlaylistFromDownload,
                onSave = { id, name, url, dir, fmt, prune, enabled ->
                    viewModel.saveManagedPlaylist(id, name, url, dir, fmt, prune, enabled)
                    showPlaylistSheet = false
                },
                onCancel = { showPlaylistSheet = false },
            )
        }
    }
}

@Composable
private fun CompactTopBar(
    selectedTab: Int,
    playlistCount: Int,
    connected: Boolean,
    connectionLabel: String,
    onSelectTab: (Int) -> Unit,
    onOpenSettings: () -> Unit,
) {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .background(MaterialTheme.colorScheme.surface)
            .statusBarsPadding(),
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .height(48.dp)
                .padding(horizontal = 8.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            TopTabButton(
                label = "Download",
                selected = selectedTab == 0,
                onClick = { onSelectTab(0) },
            )
            TopTabButton(
                label = if (playlistCount > 0) "Manage ($playlistCount)" else "Manage",
                selected = selectedTab == 1,
                onClick = { onSelectTab(1) },
            )
            TopTabButton(
                label = "Library",
                selected = selectedTab == 2,
                onClick = { onSelectTab(2) },
            )
            Spacer(Modifier.weight(1f))
            Text(
                text = connectionLabel,
                style = MaterialTheme.typography.labelSmall,
                color = if (connected) MaterialTheme.colorScheme.onSurfaceVariant else MaterialTheme.colorScheme.error,
                maxLines = 1,
            )
            IconButton(onClick = onOpenSettings) {
                Icon(
                    imageVector = Icons.Outlined.Settings,
                    contentDescription = "Settings",
                    tint = MaterialTheme.colorScheme.onSurfaceVariant,
                    modifier = Modifier.size(20.dp),
                )
            }
        }
        HorizontalDivider(color = MaterialTheme.colorScheme.outline, thickness = 1.dp)
    }
}

@Composable
private fun TopTabButton(label: String, selected: Boolean, onClick: () -> Unit) {
    Column(
        modifier = Modifier
            .clickable(onClick = onClick)
            .padding(horizontal = 10.dp, vertical = 10.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
    ) {
        Text(
            text = label,
            style = MaterialTheme.typography.labelLarge,
            fontWeight = if (selected) FontWeight.SemiBold else FontWeight.Normal,
            color = if (selected) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.onSurfaceVariant,
        )
        Spacer(Modifier.height(4.dp))
        Box(
            modifier = Modifier
                .height(2.dp)
                .width(36.dp)
                .background(if (selected) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.surface),
        )
    }
}

@Composable
private fun NoticeStrip(text: String, actionLabel: String?, onAction: () -> Unit) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .background(MaterialTheme.colorScheme.surfaceVariant)
            .padding(horizontal = 14.dp, vertical = 8.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Text(
            text = text,
            style = MaterialTheme.typography.bodySmall,
            color = WarnAmberDark,
            modifier = Modifier.weight(1f),
        )
        if (actionLabel != null) {
            TextButton(onClick = onAction) {
                Text(actionLabel, style = MaterialTheme.typography.labelLarge)
            }
        }
    }
    HorizontalDivider(color = MaterialTheme.colorScheme.outline)
}

@Composable
private fun DownloadTab(
    state: YtUiState,
    hasBottomBar: Boolean,
    onUrlChange: (String) -> Unit,
    onServerDestChange: (String) -> Unit,
    onFormatChange: (String) -> Unit,
    onPlaylistToggle: (Boolean) -> Unit,
    onNumberingToggle: (Boolean) -> Unit,
    onSyncToggle: (Boolean) -> Unit,
    onSyncToPhone: () -> Unit,
    onCancelPhoneSync: () -> Unit,
    onDownloadOnServer: () -> Unit,
    onCancelServer: () -> Unit,
    onClearLogs: () -> Unit,
    onPickPhoneFolder: () -> Unit,
    onWatchCurrent: () -> Unit,
) {
    val context = LocalContext.current
    var showFormatMenu by remember { mutableStateOf(false) }
    var showLogs by remember { mutableStateOf(false) }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
            .padding(16.dp)
            .let { if (!hasBottomBar) it.navigationBarsPadding() else it },
        verticalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        // URL input
        OutlinedTextField(
            value = state.urlInput,
            onValueChange = onUrlChange,
            label = { Text("URL") },
            placeholder = { Text("https://music.youtube.com/playlist?list=...") },
            singleLine = true,
            textStyle = MaterialTheme.typography.bodySmall,
            modifier = Modifier.fillMaxWidth(),
            trailingIcon = {
                IconButton(onClick = {
                    val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
                    val clip = cm?.primaryClip?.getItemAt(0)?.coerceToText(context)?.toString()?.trim()
                    if (!clip.isNullOrBlank()) onUrlChange(clip)
                }) {
                    Icon(Icons.Outlined.ContentPaste, contentDescription = "Paste", modifier = Modifier.size(18.dp))
                }
            },
            colors = fieldColors(),
        )

        // Phone folder selector row
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(4.dp))
                .clickable(onClick = onPickPhoneFolder)
                .padding(horizontal = 12.dp, vertical = 10.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Icon(
                Icons.Outlined.FolderOpen,
                contentDescription = null,
                tint = MaterialTheme.colorScheme.onSurfaceVariant,
                modifier = Modifier.size(18.dp),
            )
            Spacer(Modifier.width(10.dp))
            Column(modifier = Modifier.weight(1f)) {
                Text("Phone Folder", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Text(
                    text = state.prefs.localFolderLabel.ifBlank { "Tap to choose folder on phone" },
                    style = MaterialTheme.typography.bodySmall,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis,
                )
            }
            Text("Change", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }

        // Server destination folder
        OutlinedTextField(
            value = state.serverDestInput,
            onValueChange = onServerDestChange,
            label = { Text("Server Folder") },
            singleLine = true,
            textStyle = MaterialTheme.typography.bodySmall,
            modifier = Modifier.fillMaxWidth(),
            colors = fieldColors(),
        )

        // Format dropdown
        Box(modifier = Modifier.fillMaxWidth()) {
            OutlinedButton(
                onClick = { showFormatMenu = true },
                modifier = Modifier.fillMaxWidth(),
                shape = RoundedCornerShape(4.dp),
                border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
            ) {
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    Text(
                        text = state.formatChoice,
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurface,
                        maxLines = 1,
                        overflow = TextOverflow.Ellipsis,
                    )
                    Text("▾", color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
            DropdownMenu(
                expanded = showFormatMenu,
                onDismissRequest = { showFormatMenu = false },
                containerColor = MaterialTheme.colorScheme.surface,
            ) {
                state.serverState.formatOptions.forEach { fmt ->
                    DropdownMenuItem(
                        text = { Text(fmt, style = MaterialTheme.typography.bodySmall) },
                        onClick = {
                            onFormatChange(fmt)
                            showFormatMenu = false
                        },
                    )
                }
            }
        }

        // Options checkboxes
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(8.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            CompactCheck("Playlist", state.downloadPlaylist, true, onPlaylistToggle)
            CompactCheck("Number", state.numberPlaylist, state.downloadPlaylist && !state.syncMode, onNumberingToggle)
            CompactCheck("Sync", state.syncMode, true, onSyncToggle)
        }

        // Action Buttons
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            if (state.phoneSync.active) {
                Button(
                    onClick = onCancelPhoneSync,
                    modifier = Modifier.weight(1f),
                    shape = RoundedCornerShape(4.dp),
                    colors = ButtonDefaults.buttonColors(containerColor = MaterialTheme.colorScheme.error),
                ) {
                    Text("Cancel Phone Sync")
                }
            } else {
                Button(
                    onClick = onSyncToPhone,
                    modifier = Modifier.weight(1f),
                    shape = RoundedCornerShape(4.dp),
                ) {
                    Text("Sync to Phone")
                }
            }

            if (state.serverState.running) {
                OutlinedButton(
                    onClick = onCancelServer,
                    shape = RoundedCornerShape(4.dp),
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.error),
                ) {
                    Text("Stop Server", color = MaterialTheme.colorScheme.error)
                }
            } else {
                OutlinedButton(
                    onClick = onDownloadOnServer,
                    shape = RoundedCornerShape(4.dp),
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                ) {
                    Text("On Server")
                }
            }
        }

        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically,
        ) {
            TextButton(onClick = onWatchCurrent) {
                Text("+ Add to Watched Playlists")
            }
            TextButton(onClick = { showLogs = !showLogs }) {
                Text(if (showLogs) "Hide Logs (${state.logs.size})" else "Show Logs (${state.logs.size})")
            }
        }

        // Phone Sync Progress Block
        if (state.phoneSync.status.isNotBlank()) {
            ProgressPanel(
                label = "Phone Sync",
                title = "",
                status = state.phoneSync.status,
                percent = state.phoneSync.percent,
                metrics = state.phoneSync.speed,
                isError = state.phoneSync.isError,
            )
        }

        // Live Server Progress Block
        val srv = state.serverState
        val srvMetrics = buildList {
            if (srv.running && srv.speed.isNotBlank() && srv.speed != "-- MB/s") add(srv.speed)
            if (srv.running && srv.eta.isNotBlank() && srv.eta != "--:--") add("ETA ${srv.eta}")
            if (srv.queueRemaining > 0) add("+${srv.queueRemaining} queued")
        }.joinToString(" · ")

        ProgressPanel(
            label = "Server",
            title = srv.title,
            status = srv.status,
            percent = srv.percent,
            metrics = srvMetrics,
            isError = srv.statusKind == "error",
        )

        // Collapsible Server Logs Console
        if (showLogs) {
            LogConsoleBox(logs = state.logs, onClear = onClearLogs)
        }
    }
}

@Composable
private fun ManageTab(
    state: YtUiState,
    hasBottomBar: Boolean,
    onSaveSchedule: (Boolean, Int, String, String) -> Unit,
    onSyncAllServer: () -> Unit,
    onAddPlaylist: () -> Unit,
    onEditPlaylist: (ManagedPlaylist) -> Unit,
    onToggleEnabled: (ManagedPlaylist) -> Unit,
    onDeletePlaylist: (ManagedPlaylist) -> Unit,
    onSyncPlaylistServer: (ManagedPlaylist) -> Unit,
    onSyncPlaylistPhone: (ManagedPlaylist) -> Unit,
    onPlayPlaylist: (ManagedPlaylist) -> Unit,
) {
    val srvSettings = state.serverState.settings
    var autoSync by remember(srvSettings.autoSyncEnabled) { mutableStateOf(srvSettings.autoSyncEnabled) }
    var intervalText by remember(srvSettings.intervalMinutes) { mutableStateOf(srvSettings.intervalMinutes.toString()) }
    var defaultDir by remember(srvSettings.defaultDir) { mutableStateOf(srvSettings.defaultDir) }
    var defaultFormat by remember(srvSettings.defaultFormat) { mutableStateOf(srvSettings.defaultFormat) }

    LazyColumn(
        modifier = Modifier
            .fillMaxSize()
            .let { if (!hasBottomBar) it.navigationBarsPadding() else it },
    ) {
        item {
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(16.dp),
                verticalArrangement = Arrangement.spacedBy(12.dp),
            ) {
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    Column(modifier = Modifier.weight(1f)) {
                        Text("Auto-Sync Playlists", style = MaterialTheme.typography.titleSmall)
                        Text(
                            text = if (state.serverState.nextAutoSyncAt.isNotBlank()) {
                                "Next check: ${state.serverState.nextAutoSyncAt}"
                            } else {
                                "Paused"
                            },
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                    }
                    Switch(checked = autoSync, onCheckedChange = { autoSync = it })
                }

                // Interval input + presets
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(6.dp),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    OutlinedTextField(
                        value = intervalText,
                        onValueChange = { intervalText = it.filter(Char::isDigit) },
                        label = { Text("Min") },
                        singleLine = true,
                        keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number),
                        textStyle = MaterialTheme.typography.bodySmall,
                        modifier = Modifier.width(86.dp),
                        colors = fieldColors(),
                    )
                    listOf("15" to "15m", "60" to "1h", "360" to "6h", "1440" to "24h").forEach { (mins, lbl) ->
                        OutlinedButton(
                            onClick = { intervalText = mins },
                            shape = RoundedCornerShape(4.dp),
                            border = BorderStroke(
                                1.dp,
                                if (intervalText == mins) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.outline,
                            ),
                            modifier = Modifier.weight(1f),
                        ) {
                            Text(lbl, fontSize = 11.sp, maxLines = 1)
                        }
                    }
                }

                OutlinedTextField(
                    value = defaultDir,
                    onValueChange = { defaultDir = it },
                    label = { Text("Server Base Folder") },
                    singleLine = true,
                    textStyle = MaterialTheme.typography.bodySmall,
                    modifier = Modifier.fillMaxWidth(),
                    colors = fieldColors(),
                )

                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                ) {
                    Button(
                        onClick = {
                            val mins = intervalText.toIntOrNull() ?: 60
                            onSaveSchedule(autoSync, mins, defaultFormat, defaultDir)
                        },
                        shape = RoundedCornerShape(4.dp),
                        modifier = Modifier.weight(1f),
                    ) {
                        Text("Save Schedule")
                    }
                    OutlinedButton(
                        onClick = onSyncAllServer,
                        shape = RoundedCornerShape(4.dp),
                        border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                        enabled = state.serverState.managedPlaylists.any { it.enabled },
                    ) {
                        Text("Sync All")
                    }
                }
            }
            HorizontalDivider(color = MaterialTheme.colorScheme.outline)
        }

        // Watched Playlists Header
        item {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .background(MaterialTheme.colorScheme.surface)
                    .padding(horizontal = 16.dp, vertical = 10.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text(
                    "Watched Playlists (${state.serverState.managedPlaylists.size})",
                    style = MaterialTheme.typography.titleSmall,
                )
                OutlinedButton(
                    onClick = onAddPlaylist,
                    shape = RoundedCornerShape(4.dp),
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                ) {
                    Icon(Icons.Outlined.Add, contentDescription = null, modifier = Modifier.size(16.dp))
                    Spacer(Modifier.width(4.dp))
                    Text("Add")
                }
            }
            HorizontalDivider(color = MaterialTheme.colorScheme.outline)
        }

        if (state.serverState.managedPlaylists.isEmpty()) {
            item {
                Text(
                    text = "No watched playlists yet. Tap Add to keep playlists updated automatically on the server.",
                    style = MaterialTheme.typography.bodyMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    modifier = Modifier.padding(24.dp),
                )
            }
        } else {
            items(state.serverState.managedPlaylists, key = { it.id }) { pl ->
                val isRunning = state.serverState.running && state.serverState.activePlaylistId == pl.id
                ManagedPlaylistRow(
                    playlist = pl,
                    isRunning = isRunning,
                    phoneSyncActive = state.phoneSync.active,
                    onPlay = { onPlayPlaylist(pl) },
                    onToPhone = { onSyncPlaylistPhone(pl) },
                    onSyncServer = { onSyncPlaylistServer(pl) },
                    onToggleEnabled = { onToggleEnabled(pl) },
                    onEdit = { onEditPlaylist(pl) },
                    onDelete = { onDeletePlaylist(pl) },
                )
                HorizontalDivider(color = MaterialTheme.colorScheme.outline)
            }
        }
    }
}

@Composable
private fun ManagedPlaylistRow(
    playlist: ManagedPlaylist,
    isRunning: Boolean,
    phoneSyncActive: Boolean,
    onPlay: () -> Unit,
    onToPhone: () -> Unit,
    onSyncServer: () -> Unit,
    onToggleEnabled: () -> Unit,
    onEdit: () -> Unit,
    onDelete: () -> Unit,
) {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 16.dp, vertical = 12.dp),
        verticalArrangement = Arrangement.spacedBy(6.dp),
    ) {
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text(
                text = playlist.name,
                style = MaterialTheme.typography.titleMedium,
                modifier = Modifier.weight(1f),
                maxLines = 1,
                overflow = TextOverflow.Ellipsis,
            )
            Text(
                text = when {
                    isRunning -> "SYNCING"
                    !playlist.enabled -> "PAUSED"
                    playlist.pruneRemoved -> "sync + prune"
                    else -> "missing only"
                },
                style = MaterialTheme.typography.labelSmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant,
            )
        }
        Text(
            text = "${playlist.outputDir} · ${playlist.formatChoice}",
            style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant,
            maxLines = 1,
            overflow = TextOverflow.Ellipsis,
        )
        Text(
            text = if (playlist.lastSyncedAt.isNotBlank()) {
                "${playlist.lastSyncedAt} — ${playlist.lastStatus}"
            } else {
                playlist.lastStatus.ifBlank { "Not synced yet" }
            },
            style = MaterialTheme.typography.labelSmall,
            color = if (playlist.lastOk == false) MaterialTheme.colorScheme.error else MaterialTheme.colorScheme.onSurfaceVariant,
            maxLines = 2,
            overflow = TextOverflow.Ellipsis,
        )
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(6.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Button(
                onClick = onPlay,
                shape = RoundedCornerShape(4.dp),
                contentPadding = PaddingValues(horizontal = 10.dp, vertical = 6.dp),
            ) {
                Icon(Icons.Outlined.PlayArrow, contentDescription = null, modifier = Modifier.size(16.dp))
                Spacer(Modifier.width(2.dp))
                Text("Play", fontSize = 12.sp)
            }
            OutlinedButton(
                onClick = onToPhone,
                enabled = !phoneSyncActive,
                shape = RoundedCornerShape(4.dp),
                border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                contentPadding = PaddingValues(horizontal = 10.dp, vertical = 6.dp),
            ) {
                Text("To Phone", fontSize = 12.sp)
            }
            OutlinedButton(
                onClick = onSyncServer,
                enabled = !isRunning,
                shape = RoundedCornerShape(4.dp),
                border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                contentPadding = PaddingValues(horizontal = 10.dp, vertical = 6.dp),
            ) {
                Text("Server", fontSize = 12.sp)
            }
            Spacer(Modifier.weight(1f))
            TextButton(onClick = onToggleEnabled, contentPadding = PaddingValues(horizontal = 6.dp)) {
                Text(if (playlist.enabled) "Pause" else "Enable", fontSize = 12.sp)
            }
            IconButton(onClick = onEdit, modifier = Modifier.size(32.dp)) {
                Icon(Icons.Outlined.Edit, contentDescription = "Edit", modifier = Modifier.size(18.dp))
            }
            IconButton(onClick = onDelete, modifier = Modifier.size(32.dp)) {
                Icon(
                    Icons.Outlined.DeleteOutline,
                    contentDescription = "Remove",
                    tint = MaterialTheme.colorScheme.error,
                    modifier = Modifier.size(18.dp),
                )
            }
        }
    }
}

@Composable
private fun ProgressPanel(
    label: String,
    title: String,
    status: String,
    percent: Float,
    metrics: String,
    isError: Boolean,
) {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(4.dp))
            .background(MaterialTheme.colorScheme.surface)
            .padding(12.dp),
        verticalArrangement = Arrangement.spacedBy(6.dp),
    ) {
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.SpaceBetween,
        ) {
            Text(label, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Text(
                text = "%.1f%%".format(percent.coerceIn(0f, 100f)),
                style = MaterialTheme.typography.labelSmall,
                color = MaterialTheme.colorScheme.onSurface,
            )
        }
        if (title.isNotBlank()) {
            Text(title, style = MaterialTheme.typography.bodyMedium, maxLines = 1, overflow = TextOverflow.Ellipsis)
        }
        Text(
            text = status,
            style = MaterialTheme.typography.bodySmall,
            color = if (isError) MaterialTheme.colorScheme.error else MaterialTheme.colorScheme.onSurfaceVariant,
            maxLines = 2,
            overflow = TextOverflow.Ellipsis,
        )
        LinearProgressIndicator(
            progress = { (percent / 100f).coerceIn(0f, 1f) },
            modifier = Modifier
                .fillMaxWidth()
                .height(4.dp),
            color = if (isError) MaterialTheme.colorScheme.error else MaterialTheme.colorScheme.primary,
            trackColor = MaterialTheme.colorScheme.outline,
        )
        if (metrics.isNotBlank()) {
            Text(metrics, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}

@Composable
private fun LogConsoleBox(logs: List<LogEntry>, onClear: () -> Unit) {
    val listState = rememberLazyListState()
    LaunchedEffect(logs.size) {
        if (logs.isNotEmpty()) listState.scrollToItem(logs.lastIndex)
    }

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(4.dp))
            .background(ConsoleDark),
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 10.dp, vertical = 4.dp),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text("Server Output (${logs.size})", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            TextButton(onClick = onClear) {
                Text("Clear", style = MaterialTheme.typography.labelSmall)
            }
        }
        HorizontalDivider(color = MaterialTheme.colorScheme.outline)
        LazyColumn(
            state = listState,
            modifier = Modifier
                .fillMaxWidth()
                .heightIn(min = 140.dp, max = 260.dp)
                .padding(10.dp),
            verticalArrangement = Arrangement.spacedBy(2.dp),
        ) {
            items(logs, key = { it.seq }) { entry ->
                val color = when (entry.level) {
                    "error" -> MaterialTheme.colorScheme.error
                    "warning" -> WarnAmberDark
                    "debug" -> MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.7f)
                    else -> MaterialTheme.colorScheme.onSurface.copy(alpha = 0.85f)
                }
                Text(
                    text = "[${entry.ts}] ${entry.text}",
                    fontFamily = JetBrainsMono,
                    fontSize = 11.sp,
                    lineHeight = 15.sp,
                    color = color,
                )
            }
        }
    }
}

@Composable
private fun SettingsSheetContent(
    state: YtUiState,
    onSaveServer: (String, String, String) -> Unit,
    onPickPhoneFolder: () -> Unit,
    onThemeSelect: (AppThemeMode) -> Unit,
) {
    var url by remember(state.prefs.serverUrl) { mutableStateOf(state.prefs.serverUrl) }
    var token by remember(state.prefs.serverToken) { mutableStateOf(state.prefs.serverToken) }
    var deviceName by remember(state.prefs.deviceName) { mutableStateOf(state.prefs.deviceName) }

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .verticalScroll(rememberScrollState())
            .padding(horizontal = 20.dp, vertical = 8.dp)
            .navigationBarsPadding(),
        verticalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        Text("Server & App Settings", style = MaterialTheme.typography.titleMedium)

        OutlinedTextField(
            value = url,
            onValueChange = { url = it },
            label = { Text("Headless Server URL") },
            placeholder = { Text("http://192.168.2.66:8082") },
            singleLine = true,
            textStyle = MaterialTheme.typography.bodySmall,
            modifier = Modifier.fillMaxWidth(),
            colors = fieldColors(),
        )

        OutlinedTextField(
            value = token,
            onValueChange = { token = it },
            label = { Text("Access Token (optional)") },
            singleLine = true,
            visualTransformation = PasswordVisualTransformation(),
            textStyle = MaterialTheme.typography.bodySmall,
            modifier = Modifier.fillMaxWidth(),
            colors = fieldColors(),
        )

        OutlinedTextField(
            value = deviceName,
            onValueChange = { deviceName = it },
            label = { Text("Device Name (for playback handoff)") },
            placeholder = { Text("Pixel / Phone") },
            singleLine = true,
            textStyle = MaterialTheme.typography.bodySmall,
            modifier = Modifier.fillMaxWidth(),
            colors = fieldColors(),
        )

        Button(
            onClick = { onSaveServer(url, token, deviceName) },
            modifier = Modifier.fillMaxWidth(),
            shape = RoundedCornerShape(4.dp),
        ) {
            Text("Save Server & Device")
        }

        HorizontalDivider(color = MaterialTheme.colorScheme.outline)

        OutlinedButton(
            onClick = onPickPhoneFolder,
            modifier = Modifier.fillMaxWidth(),
            shape = RoundedCornerShape(4.dp),
            border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
        ) {
            Text("Phone Folder: ${state.prefs.localFolderLabel.ifBlank { "Choose…" }}")
        }

        Text("Theme", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(6.dp),
        ) {
            AppThemeMode.entries.forEach { mode ->
                val active = state.prefs.themeMode == mode
                OutlinedButton(
                    onClick = { onThemeSelect(mode) },
                    shape = RoundedCornerShape(4.dp),
                    border = BorderStroke(
                        1.dp,
                        if (active) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.outline,
                    ),
                    modifier = Modifier.weight(1f),
                ) {
                    Text(mode.label, fontSize = 11.sp, maxLines = 1)
                }
            }
        }
        Spacer(Modifier.height(12.dp))
    }
}

@Composable
private fun PlaylistEditSheetContent(
    existing: ManagedPlaylist?,
    state: YtUiState,
    prefillFromDownload: Boolean,
    onSave: (String?, String, String, String, String, Boolean, Boolean) -> Unit,
    onCancel: () -> Unit,
) {
    var name by remember {
        mutableStateOf(
            existing?.name ?: if (prefillFromDownload) {
                state.serverDestInput.trimEnd('/').substringAfterLast('/').ifBlank { "" }
            } else {
                ""
            }
        )
    }
    var url by remember {
        mutableStateOf(existing?.url ?: if (prefillFromDownload) state.urlInput else "")
    }
    var dir by remember {
        mutableStateOf(
            existing?.outputDir ?: if (prefillFromDownload) {
                state.serverDestInput.ifBlank { state.serverState.settings.defaultDir }
            } else {
                state.serverState.settings.defaultDir
            }
        )
    }
    var format by remember {
        mutableStateOf(
            existing?.formatChoice ?: if (prefillFromDownload) state.formatChoice else state.serverState.settings.defaultFormat
        )
    }
    var prune by remember { mutableStateOf(existing?.pruneRemoved ?: true) }
    var enabled by remember { mutableStateOf(existing?.enabled ?: true) }
    var showFmtMenu by remember { mutableStateOf(false) }

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .verticalScroll(rememberScrollState())
            .padding(horizontal = 20.dp, vertical = 8.dp)
            .navigationBarsPadding(),
        verticalArrangement = Arrangement.spacedBy(10.dp),
    ) {
        Text(
            text = if (existing != null) "Edit Playlist" else "Add Watched Playlist",
            style = MaterialTheme.typography.titleMedium,
        )
        OutlinedTextField(
            value = name,
            onValueChange = { name = it },
            label = { Text("Name (optional)") },
            singleLine = true,
            textStyle = MaterialTheme.typography.bodySmall,
            modifier = Modifier.fillMaxWidth(),
            colors = fieldColors(),
        )
        OutlinedTextField(
            value = url,
            onValueChange = { url = it },
            label = { Text("Playlist URL") },
            singleLine = true,
            textStyle = MaterialTheme.typography.bodySmall,
            modifier = Modifier.fillMaxWidth(),
            colors = fieldColors(),
        )
        OutlinedTextField(
            value = dir,
            onValueChange = { dir = it },
            label = { Text("Server Destination Folder") },
            singleLine = true,
            textStyle = MaterialTheme.typography.bodySmall,
            modifier = Modifier.fillMaxWidth(),
            colors = fieldColors(),
        )
        Box(modifier = Modifier.fillMaxWidth()) {
            OutlinedButton(
                onClick = { showFmtMenu = true },
                modifier = Modifier.fillMaxWidth(),
                shape = RoundedCornerShape(4.dp),
                border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
            ) {
                Text(format, style = MaterialTheme.typography.bodySmall, maxLines = 1, overflow = TextOverflow.Ellipsis)
            }
            DropdownMenu(
                expanded = showFmtMenu,
                onDismissRequest = { showFmtMenu = false },
                containerColor = MaterialTheme.colorScheme.surface,
            ) {
                state.serverState.formatOptions.forEach { f ->
                    DropdownMenuItem(
                        text = { Text(f, style = MaterialTheme.typography.bodySmall) },
                        onClick = {
                            format = f
                            showFmtMenu = false
                        },
                    )
                }
            }
        }
        CompactCheck("Remove unlisted local files", prune, true) { prune = it }
        CompactCheck("Included in auto-sync", enabled, true) { enabled = it }
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            Button(
                onClick = { onSave(existing?.id, name, url, dir, format, prune, enabled) },
                modifier = Modifier.weight(1f),
                shape = RoundedCornerShape(4.dp),
            ) {
                Text("Save")
            }
            OutlinedButton(
                onClick = onCancel,
                shape = RoundedCornerShape(4.dp),
                border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
            ) {
                Text("Cancel")
            }
        }
        Spacer(Modifier.height(12.dp))
    }
}

@Composable
private fun CompactCheck(label: String, checked: Boolean, enabled: Boolean, onCheckedChange: (Boolean) -> Unit) {
    Row(
        verticalAlignment = Alignment.CenterVertically,
        modifier = Modifier.clickable(enabled = enabled) { onCheckedChange(!checked) },
    ) {
        Checkbox(checked = checked, onCheckedChange = onCheckedChange, enabled = enabled)
        Text(
            text = label,
            style = MaterialTheme.typography.bodyMedium,
            color = if (enabled) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.onSurfaceVariant,
        )
    }
}

@Composable
private fun fieldColors() = OutlinedTextFieldDefaults.colors(
    focusedBorderColor = MaterialTheme.colorScheme.primary,
    unfocusedBorderColor = MaterialTheme.colorScheme.outline,
    focusedContainerColor = MaterialTheme.colorScheme.surface,
    unfocusedContainerColor = MaterialTheme.colorScheme.surface,
)
