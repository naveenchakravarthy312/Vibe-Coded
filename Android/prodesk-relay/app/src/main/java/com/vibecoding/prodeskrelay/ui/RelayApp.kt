package com.vibecoding.prodeskrelay.ui

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.provider.Settings
import android.widget.Toast
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.horizontalScroll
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
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.outlined.AttachFile
import androidx.compose.material.icons.outlined.ContentPaste
import androidx.compose.material.icons.outlined.Devices
import androidx.compose.material.icons.outlined.Inbox
import androidx.compose.material.icons.outlined.PowerSettingsNew
import androidx.compose.material.icons.outlined.Refresh
import androidx.compose.material.icons.outlined.Schedule
import androidx.compose.material.icons.outlined.Settings
import androidx.compose.material3.Button
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.FilterChip
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.rememberModalBottomSheetState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import com.vibecoding.prodeskrelay.model.ANDROID_DEVICE_PRESETS
import com.vibecoding.prodeskrelay.model.AppThemeMode
import com.vibecoding.prodeskrelay.model.KNOWN_DEVICES
import com.vibecoding.prodeskrelay.model.RelayDevice
import com.vibecoding.prodeskrelay.model.RelayItem
import com.vibecoding.prodeskrelay.model.RelaySettings
import com.vibecoding.prodeskrelay.model.formatBytes
import com.vibecoding.prodeskrelay.model.isHttpUrl
import com.vibecoding.prodeskrelay.model.relativeTimeLabel
import com.vibecoding.prodeskrelay.ui.theme.ErrorRedDark
import com.vibecoding.prodeskrelay.ui.theme.SuccessGreenDark
import com.vibecoding.prodeskrelay.ui.theme.WarnAmberDark

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun RelayApp(
    state: RelayUiState,
    viewModel: RelayViewModel,
    onRequestNotificationPermission: () -> Unit,
) {
    val context = LocalContext.current
    var activeTab by remember { mutableIntStateOf(0) } // 0 = Inbox, 1 = Devices
    var showSettings by remember { mutableStateOf(false) }
    val snackbarHostState = remember { SnackbarHostState() }

    LaunchedEffect(state.statusMessage, state.errorMessage) {
        val msg = state.errorMessage ?: state.statusMessage
        if (!msg.isNullOrBlank()) {
            snackbarHostState.showSnackbar(msg)
            viewModel.clearBanner()
        }
    }

    val deviceNames = remember(state.devices) {
        if (state.devices.isNotEmpty()) state.devices.map { it.name } else KNOWN_DEVICES
    }

    Scaffold(
        modifier = Modifier
            .fillMaxSize()
            .background(MaterialTheme.colorScheme.background)
            .statusBarsPadding()
            .imePadding(),
        containerColor = MaterialTheme.colorScheme.background,
        snackbarHost = { SnackbarHost(snackbarHostState) },
        topBar = {
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .background(MaterialTheme.colorScheme.background),
            ) {
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(48.dp)
                        .padding(horizontal = 14.dp),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    Text(
                        text = "ProDesk Relay",
                        style = MaterialTheme.typography.titleMedium,
                        color = MaterialTheme.colorScheme.onBackground,
                        fontWeight = FontWeight.SemiBold,
                    )
                    Spacer(Modifier.width(10.dp))
                    Box(
                        modifier = Modifier
                            .size(8.dp)
                            .clip(CircleShape)
                            .background(if (state.online) SuccessGreenDark else ErrorRedDark),
                    )
                    Spacer(Modifier.width(6.dp))
                    Text(
                        text = state.settings.deviceName,
                        style = MaterialTheme.typography.labelSmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                        maxLines = 1,
                        overflow = TextOverflow.Ellipsis,
                        modifier = Modifier.weight(1f),
                    )
                    IconButton(
                        onClick = { viewModel.refresh(silent = false, refreshDevices = activeTab == 1) },
                    ) {
                        Icon(
                            imageVector = Icons.Outlined.Refresh,
                            contentDescription = "Refresh",
                            tint = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                    }
                    IconButton(onClick = { showSettings = true }) {
                        Icon(
                            imageVector = Icons.Outlined.Settings,
                            contentDescription = "Settings",
                            tint = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                    }
                }
                HorizontalDivider(color = MaterialTheme.colorScheme.outline, thickness = 1.dp)
            }
        },
        bottomBar = {
            NavigationBar(
                modifier = Modifier.navigationBarsPadding(),
                containerColor = MaterialTheme.colorScheme.surface,
                tonalElevation = 0.dp,
            ) {
                NavigationBarItem(
                    selected = activeTab == 0,
                    onClick = { activeTab = 0 },
                    icon = { Icon(Icons.Outlined.Inbox, contentDescription = null) },
                    label = {
                        val unread = state.items.count { !it.done }
                        Text(if (unread > 0) "Inbox ($unread)" else "Inbox")
                    },
                )
                NavigationBarItem(
                    selected = activeTab == 1,
                    onClick = {
                        activeTab = 1
                        viewModel.refresh(silent = true, refreshDevices = true)
                    },
                    icon = { Icon(Icons.Outlined.Devices, contentDescription = null) },
                    label = { Text("Devices") },
                )
                NavigationBarItem(
                    selected = activeTab == 2,
                    onClick = {
                        activeTab = 2
                        viewModel.loadScreenTime(state.screenTimeDays)
                    },
                    icon = { Icon(Icons.Outlined.Schedule, contentDescription = null) },
                    label = { Text("Screen Time") },
                )
            }
        },
    ) { innerPadding ->
        Box(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding),
        ) {
            when (activeTab) {
                0 -> InboxScreen(
                    state = state,
                    deviceNames = deviceNames,
                    onSendText = { text, target, clear ->
                        viewModel.sendText(text, target, onSuccess = clear)
                    },
                    onSendFile = { uri, target, note ->
                        viewModel.sendFile(context, uri, target, note)
                    },
                    onTargetChange = viewModel::setTargetDevice,
                    onShowDoneChange = viewModel::setShowDone,
                    onCopy = { copyToClipboard(context, it) },
                    onOpenUrl = { openUrl(context, it) },
                    onSendToYtDlp = viewModel::sendToYtDlp,
                    onSaveFile = { viewModel.saveFile(context, it) },
                    onToggleDone = viewModel::toggleDone,
                    onTogglePin = viewModel::togglePin,
                    onDelete = viewModel::deleteItem,
                )
                1 -> DevicesScreen(
                    devices = state.devices,
                    onWake = viewModel::wakeDevice,
                    onSendToDevice = { devName ->
                        viewModel.setTargetDevice(devName)
                        activeTab = 0
                    },
                )
                else -> ScreenTimeScreen(
                    state = state,
                    onSelectDays = { viewModel.loadScreenTime(it) },
                    onSyncNow = { viewModel.syncScreenTimeNow(force = true) },
                    onOpenUsageSettings = {
                        try {
                            context.startActivity(
                                Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
                            )
                        } catch (_: Exception) {
                            Toast.makeText(context, "Open Usage Access in Android Settings", Toast.LENGTH_SHORT).show()
                        }
                    },
                )
            }
        }
    }

    if (showSettings) {
        SettingsBottomSheet(
            current = state.settings,
            deviceNames = deviceNames,
            onDismiss = { showSettings = false },
            onSave = { updated ->
                if (updated.serviceEnabled && !state.settings.serviceEnabled) {
                    onRequestNotificationPermission()
                }
                viewModel.saveSettings(updated)
                showSettings = false
            },
        )
    }
}

@Composable
private fun InboxScreen(
    state: RelayUiState,
    deviceNames: List<String>,
    onSendText: (String, String, () -> Unit) -> Unit,
    onSendFile: (Uri, String, String) -> Unit,
    onTargetChange: (String) -> Unit,
    onShowDoneChange: (Boolean) -> Unit,
    onCopy: (String) -> Unit,
    onOpenUrl: (String) -> Unit,
    onSendToYtDlp: (RelayItem) -> Unit,
    onSaveFile: (RelayItem) -> Unit,
    onToggleDone: (RelayItem) -> Unit,
    onTogglePin: (RelayItem) -> Unit,
    onDelete: (RelayItem) -> Unit,
) {
    val context = LocalContext.current
    var draftText by remember { mutableStateOf("") }

    val filePicker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) {
            onSendFile(uri, state.targetDevice, draftText.trim())
            draftText = ""
        }
    }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(14.dp),
        verticalArrangement = Arrangement.spacedBy(10.dp),
    ) {
        item(key = "composer") {
            Surface(
                modifier = Modifier.fillMaxWidth(),
                shape = RoundedCornerShape(8.dp),
                color = MaterialTheme.colorScheme.surface,
                border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
            ) {
                Column(
                    modifier = Modifier.padding(12.dp),
                    verticalArrangement = Arrangement.spacedBy(10.dp),
                ) {
                    Row(
                        modifier = Modifier.horizontalScroll(rememberScrollState()),
                        horizontalArrangement = Arrangement.spacedBy(6.dp),
                    ) {
                        deviceNames.forEach { name ->
                            FilterChip(
                                selected = state.targetDevice.equals(name, ignoreCase = true),
                                onClick = { onTargetChange(name) },
                                label = { Text(name, maxLines = 1, style = MaterialTheme.typography.labelMedium) },
                            )
                        }
                    }

                    OutlinedTextField(
                        value = draftText,
                        onValueChange = { draftText = it },
                        modifier = Modifier.fillMaxWidth(),
                        placeholder = {
                            Text(
                                "Paste a link, note, or snippet for ${state.targetDevice}…",
                                style = MaterialTheme.typography.bodyMedium,
                            )
                        },
                        textStyle = MaterialTheme.typography.bodyMedium,
                        minLines = 2,
                        maxLines = 5,
                    )

                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.spacedBy(6.dp),
                        verticalAlignment = Alignment.CenterVertically,
                    ) {
                        IconButton(
                            onClick = {
                                val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                                val text = cm.primaryClip?.takeIf { it.itemCount > 0 }
                                    ?.getItemAt(0)?.coerceToText(context)?.toString().orEmpty()
                                if (text.isNotBlank()) draftText = text
                            },
                        ) {
                            Icon(Icons.Outlined.ContentPaste, contentDescription = "Paste clipboard")
                        }
                        IconButton(onClick = { filePicker.launch(arrayOf("*/*")) }) {
                            Icon(Icons.Outlined.AttachFile, contentDescription = "Attach file")
                        }
                        Spacer(Modifier.weight(1f))
                        Button(
                            enabled = !state.sending && draftText.isNotBlank(),
                            onClick = { onSendText(draftText, state.targetDevice) { draftText = "" } },
                        ) {
                            Text(if (state.sending) "Sending…" else "Send")
                        }
                    }
                }
            }
        }

        item(key = "header") {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 2.dp, vertical = 2.dp),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.SpaceBetween,
            ) {
                Text(
                    text = if (state.settings.includeShared) {
                        "Inbox · Direct + Shared"
                    } else {
                        "Inbox · Direct only"
                    },
                    style = MaterialTheme.typography.labelMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                )
                FilterChip(
                    selected = state.showDone,
                    onClick = { onShowDoneChange(!state.showDone) },
                    label = { Text("Show done", style = MaterialTheme.typography.labelSmall) },
                )
            }
        }

        if (state.items.isEmpty()) {
            item(key = "empty") {
                Surface(
                    modifier = Modifier.fillMaxWidth(),
                    shape = RoundedCornerShape(8.dp),
                    color = MaterialTheme.colorScheme.surface,
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                ) {
                    Column(
                        modifier = Modifier.padding(24.dp),
                        horizontalAlignment = Alignment.CenterHorizontally,
                    ) {
                        Text(
                            text = if (state.online) "Inbox is clear" else "Offline — waiting for LAN",
                            style = MaterialTheme.typography.titleMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                        Spacer(Modifier.height(4.dp))
                        Text(
                            text = state.settings.normalizedServerUrl,
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                    }
                }
            }
        } else {
            items(state.items, key = { it.id }) { item ->
                RelayItemCard(
                    item = item,
                    onCopy = { onCopy(item.content) },
                    onOpen = { onOpenUrl(item.content) },
                    onYtDlp = { onSendToYtDlp(item) },
                    onSave = { onSaveFile(item) },
                    onToggleDone = { onToggleDone(item) },
                    onTogglePin = { onTogglePin(item) },
                    onDelete = { onDelete(item) },
                )
            }
        }
    }
}

@Composable
private fun RelayItemCard(
    item: RelayItem,
    onCopy: () -> Unit,
    onOpen: () -> Unit,
    onYtDlp: () -> Unit,
    onSave: () -> Unit,
    onToggleDone: () -> Unit,
    onTogglePin: () -> Unit,
    onDelete: () -> Unit,
) {
    val borderColor = when {
        item.pinned -> WarnAmberDark
        else -> MaterialTheme.colorScheme.outline
    }

    Surface(
        modifier = Modifier.fillMaxWidth(),
        shape = RoundedCornerShape(8.dp),
        color = MaterialTheme.colorScheme.surface,
        border = BorderStroke(1.dp, borderColor),
    ) {
        Column(
            modifier = Modifier.padding(12.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.SpaceBetween,
            ) {
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(6.dp),
                    modifier = Modifier.weight(1f),
                ) {
                    Text(
                        text = item.kind.uppercase(),
                        style = MaterialTheme.typography.labelSmall,
                        color = MaterialTheme.colorScheme.primary,
                    )
                    if (item.pinned) {
                        Text("PIN", style = MaterialTheme.typography.labelSmall, color = WarnAmberDark)
                    }
                    Text(
                        text = "${item.senderDevice} → ${item.targetDevice}",
                        style = MaterialTheme.typography.labelSmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                        maxLines = 1,
                        overflow = TextOverflow.Ellipsis,
                    )
                }
                Text(
                    text = relativeTimeLabel(item.createdAt),
                    style = MaterialTheme.typography.labelSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                )
            }

            if (item.kind == "file") {
                Surface(
                    modifier = Modifier.fillMaxWidth(),
                    shape = RoundedCornerShape(6.dp),
                    color = MaterialTheme.colorScheme.surfaceVariant,
                ) {
                    Column(modifier = Modifier.padding(10.dp)) {
                        Text(
                            text = item.fileName.ifBlank { "attachment" },
                            style = MaterialTheme.typography.bodyMedium,
                            color = MaterialTheme.colorScheme.onSurface,
                        )
                        Text(
                            text = "${formatBytes(item.fileSize)} · ${item.fileMime}",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                    }
                }
            }

            if (item.content.isNotBlank()) {
                Text(
                    text = item.content,
                    style = MaterialTheme.typography.bodyMedium,
                    color = if (item.kind == "url") {
                        MaterialTheme.colorScheme.primary
                    } else {
                        MaterialTheme.colorScheme.onSurface
                    },
                    maxLines = 8,
                    overflow = TextOverflow.Ellipsis,
                )
            }

            Row(
                modifier = Modifier.horizontalScroll(rememberScrollState()),
                horizontalArrangement = Arrangement.spacedBy(2.dp),
                verticalAlignment = Alignment.CenterVertically,
            ) {
                if (item.content.isNotBlank()) {
                    TextButton(onClick = onCopy) { Text("Copy") }
                }
                if (item.kind == "url" && isHttpUrl(item.content)) {
                    TextButton(onClick = onOpen) { Text("Open") }
                }
                if (item.isYoutube) {
                    TextButton(onClick = onYtDlp) { Text("YT-DLP") }
                }
                if (item.kind == "file" && item.hasFile) {
                    TextButton(onClick = onSave) { Text("Save") }
                }
                TextButton(onClick = onToggleDone) {
                    Text(if (item.done) "Active" else "Done")
                }
                TextButton(onClick = onTogglePin) {
                    Text(if (item.pinned) "Unpin" else "Pin")
                }
                TextButton(onClick = onDelete) {
                    Text("Delete", color = ErrorRedDark)
                }
            }
        }
    }
}

@Composable
private fun DevicesScreen(
    devices: List<RelayDevice>,
    onWake: (RelayDevice) -> Unit,
    onSendToDevice: (String) -> Unit,
) {
    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(14.dp),
        verticalArrangement = Arrangement.spacedBy(10.dp),
    ) {
        if (devices.isEmpty()) {
            item {
                Text(
                    text = "No devices loaded yet. Check server URL in Settings.",
                    style = MaterialTheme.typography.bodyMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    modifier = Modifier.padding(16.dp),
                )
            }
        } else {
            items(devices, key = { it.id }) { dev ->
                Surface(
                    modifier = Modifier.fillMaxWidth(),
                    shape = RoundedCornerShape(8.dp),
                    color = MaterialTheme.colorScheme.surface,
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                ) {
                    Column(
                        modifier = Modifier.padding(14.dp),
                        verticalArrangement = Arrangement.spacedBy(8.dp),
                    ) {
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.SpaceBetween,
                        ) {
                            Text(
                                text = dev.name,
                                style = MaterialTheme.typography.titleMedium,
                                color = MaterialTheme.colorScheme.onSurface,
                            )
                            val dotColor = when {
                                dev.isShared -> MaterialTheme.colorScheme.onSurfaceVariant
                                dev.online == true -> SuccessGreenDark
                                dev.online == false -> ErrorRedDark
                                else -> MaterialTheme.colorScheme.onSurfaceVariant
                            }
                            val label = when {
                                dev.isShared -> "shared"
                                dev.online == true -> "online"
                                dev.online == false -> "offline"
                                else -> "unknown"
                            }
                            Row(
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(5.dp),
                            ) {
                                Box(
                                    modifier = Modifier
                                        .size(7.dp)
                                        .clip(CircleShape)
                                        .background(dotColor),
                                )
                                Text(label, style = MaterialTheme.typography.labelSmall, color = dotColor)
                            }
                        }

                        if (!dev.isShared) {
                            val meta = buildString {
                                if (dev.ip.isNotBlank()) append(dev.ip)
                                if (dev.mac.isNotBlank()) {
                                    if (isNotEmpty()) append(" · ")
                                    append(dev.mac)
                                }
                                if (isEmpty()) append("No IP/MAC configured")
                            }
                            Text(
                                text = meta,
                                style = MaterialTheme.typography.labelSmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                            )
                        }

                        Row(
                            horizontalArrangement = Arrangement.spacedBy(8.dp),
                            verticalAlignment = Alignment.CenterVertically,
                        ) {
                            OutlinedButton(onClick = { onSendToDevice(dev.name) }) {
                                Text("Send (${dev.unreadCount})")
                            }
                            if (dev.canWake) {
                                Button(onClick = { onWake(dev) }) {
                                    Icon(
                                        imageVector = Icons.Outlined.PowerSettingsNew,
                                        contentDescription = null,
                                        modifier = Modifier.size(16.dp),
                                    )
                                    Spacer(Modifier.width(6.dp))
                                    Text("Wake")
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
private fun SettingsBottomSheet(
    current: RelaySettings,
    deviceNames: List<String>,
    onDismiss: () -> Unit,
    onSave: (RelaySettings) -> Unit,
) {
    val sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true)
    var serverUrl by remember { mutableStateOf(current.serverUrl) }
    var token by remember { mutableStateOf(current.token) }
    var deviceName by remember { mutableStateOf(current.deviceName) }
    var defaultTarget by remember { mutableStateOf(current.defaultTarget) }
    var includeShared by remember { mutableStateOf(current.includeShared) }
    var autoSendShare by remember { mutableStateOf(current.autoSendShare) }
    var serviceEnabled by remember { mutableStateOf(current.serviceEnabled) }
    var screentimeEnabled by remember { mutableStateOf(current.screentimeEnabled) }
    var themeMode by remember { mutableStateOf(current.themeMode) }
    var dynamicColor by remember { mutableStateOf(current.dynamicColor) }
    val context = LocalContext.current
    val hasUsage = remember { com.vibecoding.prodeskrelay.screentime.ScreenTimeCollector.hasUsageAccess(context) }

    ModalBottomSheet(
        onDismissRequest = onDismiss,
        sheetState = sheetState,
        containerColor = MaterialTheme.colorScheme.surface,
        shape = RoundedCornerShape(topStart = 16.dp, topEnd = 16.dp),
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .verticalScroll(rememberScrollState())
                .padding(horizontal = 18.dp, vertical = 8.dp)
                .navigationBarsPadding(),
            verticalArrangement = Arrangement.spacedBy(12.dp),
        ) {
            Text("Settings", style = MaterialTheme.typography.titleLarge)

            OutlinedTextField(
                value = serverUrl,
                onValueChange = { serverUrl = it },
                label = { Text("Server URL") },
                singleLine = true,
                modifier = Modifier.fillMaxWidth(),
            )

            OutlinedTextField(
                value = token,
                onValueChange = { token = it },
                label = { Text("Auth token (optional)") },
                singleLine = true,
                visualTransformation = PasswordVisualTransformation(),
                modifier = Modifier.fillMaxWidth(),
            )

            OutlinedTextField(
                value = deviceName,
                onValueChange = { deviceName = it },
                label = { Text("This device name") },
                singleLine = true,
                modifier = Modifier.fillMaxWidth(),
            )
            Row(
                modifier = Modifier.horizontalScroll(rememberScrollState()),
                horizontalArrangement = Arrangement.spacedBy(6.dp),
            ) {
                ANDROID_DEVICE_PRESETS.forEach { preset ->
                    FilterChip(
                        selected = deviceName.equals(preset, ignoreCase = true),
                        onClick = { deviceName = preset },
                        label = { Text(preset, style = MaterialTheme.typography.labelSmall) },
                    )
                }
            }

            Text("Default send target", style = MaterialTheme.typography.labelMedium)
            Row(
                modifier = Modifier.horizontalScroll(rememberScrollState()),
                horizontalArrangement = Arrangement.spacedBy(6.dp),
            ) {
                deviceNames.forEach { target ->
                    FilterChip(
                        selected = defaultTarget.equals(target, ignoreCase = true),
                        onClick = { defaultTarget = target },
                        label = { Text(target, style = MaterialTheme.typography.labelSmall) },
                    )
                }
            }

            SettingsSwitchRow("Include Any / Shared in inbox", includeShared) { includeShared = it }
            SettingsSwitchRow("Auto-send Share Sheet to default", autoSendShare) { autoSendShare = it }
            SettingsSwitchRow("Background SSE listener", serviceEnabled) { serviceEnabled = it }
            SettingsSwitchRow("Sync screen time to ProDesk Relay", screentimeEnabled) { screentimeEnabled = it }
            if (screentimeEnabled && !hasUsage) {
                OutlinedButton(
                    onClick = {
                        try {
                            context.startActivity(
                                Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
                            )
                        } catch (_: Exception) {
                            Toast.makeText(context, "Open Usage Access in Android Settings", Toast.LENGTH_SHORT).show()
                        }
                    },
                    modifier = Modifier.fillMaxWidth(),
                ) {
                    Text("Grant Usage Access permission")
                }
            }

            Text("Theme", style = MaterialTheme.typography.labelMedium)
            Row(
                modifier = Modifier.horizontalScroll(rememberScrollState()),
                horizontalArrangement = Arrangement.spacedBy(6.dp),
            ) {
                AppThemeMode.entries.forEach { mode ->
                    FilterChip(
                        selected = themeMode == mode,
                        onClick = { themeMode = mode },
                        label = { Text(mode.label, style = MaterialTheme.typography.labelSmall) },
                    )
                }
            }
            SettingsSwitchRow("Material You dynamic color", dynamicColor) { dynamicColor = it }

            Spacer(Modifier.height(4.dp))
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.End,
            ) {
                TextButton(onClick = onDismiss) { Text("Cancel") }
                Spacer(Modifier.width(8.dp))
                Button(
                    onClick = {
                        onSave(
                            RelaySettings(
                                serverUrl = serverUrl,
                                token = token,
                                deviceName = deviceName,
                                defaultTarget = defaultTarget,
                                includeShared = includeShared,
                                autoSendShare = autoSendShare,
                                serviceEnabled = serviceEnabled,
                                themeMode = themeMode,
                                dynamicColor = dynamicColor,
                                screentimeEnabled = screentimeEnabled,
                            ),
                        )
                    },
                ) {
                    Text("Save")
                }
            }
            Spacer(Modifier.height(12.dp))
        }
    }
}

@Composable
private fun SettingsSwitchRow(
    label: String,
    checked: Boolean,
    onCheckedChange: (Boolean) -> Unit,
) {
    Row(
        modifier = Modifier.fillMaxWidth(),
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.SpaceBetween,
    ) {
        Text(
            text = label,
            style = MaterialTheme.typography.bodyMedium,
            color = MaterialTheme.colorScheme.onSurface,
            modifier = Modifier.weight(1f),
        )
        Switch(checked = checked, onCheckedChange = onCheckedChange)
    }
}

@Composable
private fun ScreenTimeScreen(
    state: RelayUiState,
    onSelectDays: (Int) -> Unit,
    onSyncNow: () -> Unit,
    onOpenUsageSettings: () -> Unit,
) {
    val context = LocalContext.current
    val hasUsage = remember { com.vibecoding.prodeskrelay.screentime.ScreenTimeCollector.hasUsageAccess(context) }
    val report = state.screenTimeReport

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(14.dp),
        verticalArrangement = Arrangement.spacedBy(10.dp),
    ) {
        item(key = "controls") {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    listOf(1 to "Today", 7 to "7d", 30 to "30d").forEach { (days, label) ->
                        FilterChip(
                            selected = state.screenTimeDays == days,
                            onClick = { onSelectDays(days) },
                            label = { Text(label, style = MaterialTheme.typography.labelSmall) },
                        )
                    }
                }
                Button(
                    enabled = !state.syncingScreenTime,
                    onClick = if (hasUsage) onSyncNow else onOpenUsageSettings,
                ) {
                    Text(
                        when {
                            !hasUsage -> "Grant access"
                            state.syncingScreenTime -> "Syncing…"
                            else -> "Sync now"
                        },
                        style = MaterialTheme.typography.labelMedium,
                    )
                }
            }
        }

        if (report == null) {
            item(key = "empty") {
                Surface(
                    modifier = Modifier.fillMaxWidth(),
                    shape = RoundedCornerShape(8.dp),
                    color = MaterialTheme.colorScheme.surface,
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                ) {
                    Text(
                        text = "Loading Screen Time from ${state.settings.normalizedServerUrl}…",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                        modifier = Modifier.padding(20.dp),
                    )
                }
            }
        } else {
            item(key = "summary") {
                Surface(
                    modifier = Modifier.fillMaxWidth(),
                    shape = RoundedCornerShape(8.dp),
                    color = MaterialTheme.colorScheme.surface,
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                ) {
                    Column(
                        modifier = Modifier.padding(14.dp),
                        verticalArrangement = Arrangement.spacedBy(8.dp),
                    ) {
                        Text(
                            text = if (report.days == 1) "TOTAL TODAY (${report.date})" else "TOTAL (${report.days}D)",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                        )
                        Text(
                            text = com.vibecoding.prodeskrelay.model.formatDuration(report.totalSeconds),
                            style = MaterialTheme.typography.titleLarge,
                            color = MaterialTheme.colorScheme.onSurface,
                        )
                        if (report.devices.isNotEmpty()) {
                            val totalAll = report.devices.sumOf { it.totalSeconds }.coerceAtLeast(1)
                            report.devices.forEach { dev ->
                                val frac = (dev.totalSeconds.toFloat() / totalAll.toFloat()).coerceIn(0f, 1f)
                                Column(verticalArrangement = Arrangement.spacedBy(3.dp)) {
                                    Row(
                                        modifier = Modifier.fillMaxWidth(),
                                        horizontalArrangement = Arrangement.SpaceBetween,
                                    ) {
                                        Text(
                                            text = dev.deviceName,
                                            style = MaterialTheme.typography.labelMedium,
                                            color = MaterialTheme.colorScheme.onSurface,
                                        )
                                        Text(
                                            text = com.vibecoding.prodeskrelay.model.formatDuration(dev.totalSeconds),
                                            style = MaterialTheme.typography.labelSmall,
                                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                                        )
                                    }
                                    Box(
                                        modifier = Modifier
                                            .fillMaxWidth()
                                            .height(5.dp)
                                            .clip(RoundedCornerShape(3.dp))
                                            .background(MaterialTheme.colorScheme.surfaceVariant),
                                    ) {
                                        Box(
                                            modifier = Modifier
                                                .fillMaxWidth(frac)
                                                .height(5.dp)
                                                .background(MaterialTheme.colorScheme.primary),
                                        )
                                    }
                                }
                            }
                        } else {
                            Text(
                                text = "No devices have synced yet. Enable Sync screen time in Settings.",
                                style = MaterialTheme.typography.labelSmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                            )
                        }
                    }
                }
            }

            if (report.apps.isNotEmpty()) {
                val maxAppSec = report.apps.maxOf { it.seconds }.coerceAtLeast(1)
                items(report.apps.take(25), key = { "${it.appId}:${it.appName}" }) { app ->
                    val parsedColor = remember(app.color) {
                        try {
                            Color(android.graphics.Color.parseColor(app.color))
                        } catch (_: Exception) {
                            Color(0xFF6C7086)
                        }
                    }
                    Surface(
                        modifier = Modifier.fillMaxWidth(),
                        shape = RoundedCornerShape(6.dp),
                        color = MaterialTheme.colorScheme.surface,
                        border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                    ) {
                        Column(
                            modifier = Modifier.padding(10.dp),
                            verticalArrangement = Arrangement.spacedBy(5.dp),
                        ) {
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(8.dp),
                            ) {
                                Row(
                                    verticalAlignment = Alignment.CenterVertically,
                                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                                    modifier = Modifier.weight(1f),
                                ) {
                                    Box(
                                        modifier = Modifier
                                            .size(8.dp)
                                            .clip(CircleShape)
                                            .background(parsedColor),
                                    )
                                    Text(
                                        text = app.appName,
                                        style = MaterialTheme.typography.bodyMedium,
                                        color = MaterialTheme.colorScheme.onSurface,
                                        maxLines = 1,
                                        softWrap = false,
                                        overflow = TextOverflow.Ellipsis,
                                        modifier = Modifier.weight(1f, fill = false),
                                    )
                                    Text(
                                        text = app.category,
                                        style = MaterialTheme.typography.labelSmall,
                                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                                        maxLines = 1,
                                        softWrap = false,
                                    )
                                }
                                Text(
                                    text = com.vibecoding.prodeskrelay.model.formatDuration(app.seconds),
                                    style = MaterialTheme.typography.labelSmall,
                                    color = MaterialTheme.colorScheme.onSurface,
                                    maxLines = 1,
                                    softWrap = false,
                                )
                            }
                            Box(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .height(4.dp)
                                    .clip(RoundedCornerShape(2.dp))
                                    .background(MaterialTheme.colorScheme.surfaceVariant),
                            ) {
                                Box(
                                    modifier = Modifier
                                        .fillMaxWidth((app.seconds.toFloat() / maxAppSec.toFloat()).coerceIn(0f, 1f))
                                        .height(4.dp)
                                        .background(parsedColor),
                                )
                            }
                        }
                    }
                }
            }
        }
    }
}

private fun copyToClipboard(context: Context, text: String) {
    val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
    cm.setPrimaryClip(ClipData.newPlainText("ProDesk Relay", text))
    Toast.makeText(context, "Copied", Toast.LENGTH_SHORT).show()
}

private fun openUrl(context: Context, rawUrl: String) {
    if (!isHttpUrl(rawUrl)) return
    try {
        val intent = Intent(Intent.ACTION_VIEW, Uri.parse(rawUrl.trim())).apply {
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        context.startActivity(intent)
    } catch (_: Exception) {
        Toast.makeText(context, "No browser found for URL", Toast.LENGTH_SHORT).show()
    }
}
