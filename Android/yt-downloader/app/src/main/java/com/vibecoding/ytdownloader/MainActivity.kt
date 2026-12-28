package com.vibecoding.ytdownloader

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.activity.viewModels
import androidx.compose.runtime.getValue
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.vibecoding.ytdownloader.ui.YtDownloaderApp
import com.vibecoding.ytdownloader.ui.theme.YtDownloaderTheme
import com.vibecoding.ytdownloader.viewmodel.YtDownloaderViewModel

class MainActivity : ComponentActivity() {
    private val viewModel: YtDownloaderViewModel by viewModels()

    private val folderPicker = registerForActivityResult(ActivityResultContracts.OpenDocumentTree()) { uri: Uri? ->
        if (uri != null) {
            val flags = Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION
            runCatching { contentResolver.takePersistableUriPermission(uri, flags) }
            val label = uri.lastPathSegment?.substringAfter(':') ?: uri.toString()
            viewModel.saveLocalFolder(uri, label)
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        handleIncomingIntent(intent)

        setContent {
            val state by viewModel.uiState.collectAsStateWithLifecycle()
            YtDownloaderTheme(themeMode = state.prefs.themeMode) {
                YtDownloaderApp(
                    viewModel = viewModel,
                    onPickPhoneFolder = { folderPicker.launch(null) },
                )
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        handleIncomingIntent(intent)
    }

    private fun handleIncomingIntent(intent: Intent?) {
        if (intent?.action == Intent.ACTION_SEND && intent.type == "text/plain") {
            val shared = intent.getStringExtra(Intent.EXTRA_TEXT)
            if (!shared.isNullOrBlank()) {
                viewModel.onSharedTextReceived(shared)
            }
        }
    }
}
