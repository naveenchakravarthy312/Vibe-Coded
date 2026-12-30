package com.vibecoding.prodeskrelay

import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Button
import androidx.compose.material3.Checkbox
import androidx.compose.material3.FilterChip
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.lifecycle.lifecycleScope
import com.vibecoding.prodeskrelay.data.RelayApiClient
import com.vibecoding.prodeskrelay.data.RelaySettingsStore
import com.vibecoding.prodeskrelay.model.KNOWN_DEVICES
import com.vibecoding.prodeskrelay.model.RelaySettings
import com.vibecoding.prodeskrelay.ui.theme.ProDeskRelayTheme
import kotlinx.coroutines.launch

/**
 * Handles both:
 * 1) Android native Share Sheet (`ACTION_SEND` for text/URLs and files/images)
 * 2) Quick Settings Tile ("Send Clipboard") — grabs clipboard cleanly once focused
 *    (strictly respecting Android 10+ background clipboard restrictions).
 */
class QuickSendActivity : ComponentActivity() {
    companion object {
        const val ACTION_QUICK_SEND_CLIPBOARD = "com.vibecoding.prodeskrelay.QUICK_SEND_CLIPBOARD"
    }

    private val api = RelayApiClient()
    private lateinit var store: RelaySettingsStore
    private var clipboardHandled = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        store = RelaySettingsStore(applicationContext)

        if (intent?.action == ACTION_QUICK_SEND_CLIPBOARD) {
            // Wait for window focus (onWindowFocusChanged) before reading clipboard on Android 10+
            setContent {
                ProDeskRelayTheme {
                    Box(modifier = Modifier.fillMaxSize())
                }
            }
            return
        }

        val sharedText = intent?.getStringExtra(Intent.EXTRA_TEXT)?.trim()
            ?.takeIf { it.isNotEmpty() }
            ?: intent?.clipData?.takeIf { it.itemCount > 0 }
                ?.getItemAt(0)?.coerceToText(this)?.toString()?.trim().orEmpty()
        val sharedUri: Uri? = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            intent?.getParcelableExtra(Intent.EXTRA_STREAM, Uri::class.java)
        } else {
            @Suppress("DEPRECATION")
            intent?.getParcelableExtra(Intent.EXTRA_STREAM)
        }

        if (sharedText.isEmpty() && sharedUri == null) {
            Toast.makeText(this, "Nothing to send", Toast.LENGTH_SHORT).show()
            finish()
            return
        }

        setContent {
            var settings by remember { mutableStateOf<RelaySettings?>(null) }
            var devices by remember { mutableStateOf(KNOWN_DEVICES) }

            LaunchedEffect(Unit) {
                val loaded = store.getSettings()
                settings = loaded
                try {
                    val remote = api.listDevices(loaded)
                    if (remote.isNotEmpty()) devices = remote.map { it.name }
                } catch (_: Exception) {
                    // Keep KNOWN_DEVICES fallback when offline
                }
                if (loaded.autoSendShare) {
                    sendNow(loaded, loaded.defaultTarget, sharedText, sharedUri)
                }
            }

            val currentSettings = settings
            ProDeskRelayTheme(
                themeMode = currentSettings?.themeMode ?: com.vibecoding.prodeskrelay.model.AppThemeMode.DARK,
                dynamicColor = currentSettings?.dynamicColor ?: true,
            ) {
                if (currentSettings != null && !currentSettings.autoSendShare) {
                    ShareSheetCard(
                        devices = devices,
                        initialTarget = currentSettings.defaultTarget,
                        previewText = if (sharedUri != null) {
                            buildString {
                                append("File attachment")
                                if (sharedText.isNotBlank()) append(" · ").append(sharedText)
                            }
                        } else {
                            sharedText
                        },
                        onDismiss = { finish() },
                        onSend = { target, alwaysAuto ->
                            lifecycleScope.launch {
                                store.setDefaultTarget(target)
                                if (alwaysAuto) store.setAutoSendShare(true)
                                sendNow(currentSettings, target, sharedText, sharedUri)
                            }
                        },
                    )
                }
            }
        }
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus && !clipboardHandled && intent?.action == ACTION_QUICK_SEND_CLIPBOARD) {
            clipboardHandled = true
            val cm = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
            val clipText = cm.primaryClip
                ?.takeIf { it.itemCount > 0 }
                ?.getItemAt(0)
                ?.coerceToText(this)
                ?.toString()
                ?.trim()
                .orEmpty()

            if (clipText.isEmpty()) {
                Toast.makeText(this, "Clipboard is empty", Toast.LENGTH_SHORT).show()
                finish()
                return
            }

            lifecycleScope.launch {
                val settings = store.getSettings()
                sendNow(settings, settings.defaultTarget, clipText, null)
            }
        }
    }

    private suspend fun sendNow(settings: RelaySettings, target: String, text: String, uri: Uri?) {
        try {
            if (uri != null) {
                api.sendFileFromUri(applicationContext, settings, target, uri, note = text)
                Toast.makeText(applicationContext, "Sent file to $target", Toast.LENGTH_SHORT).show()
            } else {
                api.sendText(settings, target, text)
                Toast.makeText(applicationContext, "Sent to $target", Toast.LENGTH_SHORT).show()
            }
        } catch (e: Exception) {
            Toast.makeText(applicationContext, e.message ?: "Relay send failed", Toast.LENGTH_LONG).show()
        } finally {
            finish()
        }
    }
}

@Composable
private fun ShareSheetCard(
    devices: List<String>,
    initialTarget: String,
    previewText: String,
    onDismiss: () -> Unit,
    onSend: (String, Boolean) -> Unit,
) {
    var selectedTarget by remember { mutableStateOf(initialTarget) }
    var alwaysAuto by remember { mutableStateOf(false) }
    var sending by remember { mutableStateOf(false) }
    val scope = rememberCoroutineScope()

    Box(
        modifier = Modifier
            .fillMaxSize()
            .clickable(onClick = onDismiss),
        contentAlignment = Alignment.BottomCenter,
    ) {
        Surface(
            modifier = Modifier
                .fillMaxWidth()
                .navigationBarsPadding()
                .clickable(enabled = false) {},
            shape = RoundedCornerShape(topStart = 16.dp, topEnd = 16.dp),
            color = MaterialTheme.colorScheme.surface,
            border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
        ) {
            Column(
                modifier = Modifier.padding(18.dp),
                verticalArrangement = Arrangement.spacedBy(12.dp),
            ) {
                Text(
                    text = "Send to ProDesk Relay",
                    style = MaterialTheme.typography.titleMedium,
                    color = MaterialTheme.colorScheme.onSurface,
                )
                Surface(
                    modifier = Modifier.fillMaxWidth(),
                    shape = RoundedCornerShape(6.dp),
                    color = MaterialTheme.colorScheme.surfaceVariant,
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                ) {
                    Text(
                        text = previewText,
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurface,
                        maxLines = 3,
                        overflow = TextOverflow.Ellipsis,
                        modifier = Modifier.padding(10.dp),
                    )
                }
                Text(
                    text = "Target device",
                    style = MaterialTheme.typography.labelMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                )
                Row(
                    modifier = Modifier.horizontalScroll(rememberScrollState()),
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                ) {
                    devices.forEach { name ->
                        FilterChip(
                            selected = selectedTarget.equals(name, ignoreCase = true),
                            onClick = { selectedTarget = name },
                            label = { Text(name, maxLines = 1) },
                        )
                    }
                }
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    modifier = Modifier.clickable { alwaysAuto = !alwaysAuto },
                ) {
                    Checkbox(checked = alwaysAuto, onCheckedChange = { alwaysAuto = it })
                    Spacer(Modifier.width(4.dp))
                    Text(
                        text = "Always send immediately to default target",
                        style = MaterialTheme.typography.labelMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                    )
                }
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.End,
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    TextButton(onClick = onDismiss) { Text("Cancel") }
                    Spacer(Modifier.width(8.dp))
                    Button(
                        enabled = !sending,
                        onClick = {
                            sending = true
                            scope.launch { onSend(selectedTarget, alwaysAuto) }
                        },
                    ) {
                        Text(if (sending) "Sending…" else "Send")
                    }
                }
                Spacer(Modifier.height(2.dp))
            }
        }
    }
}
