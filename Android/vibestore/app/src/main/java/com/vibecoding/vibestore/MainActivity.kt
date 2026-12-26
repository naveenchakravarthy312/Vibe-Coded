package com.vibecoding.vibestore

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.provider.Settings
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.viewModels
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.compose.LocalLifecycleOwner
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.repeatOnLifecycle
import com.vibecoding.vibestore.ui.StoreViewModel
import com.vibecoding.vibestore.ui.VibeStoreScreen
import com.vibecoding.vibestore.ui.theme.VibeStoreTheme

class MainActivity : ComponentActivity() {
    private val viewModel: StoreViewModel by viewModels()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()

        setContent {
            val state by viewModel.uiState.collectAsStateWithLifecycle()
            val lifecycleOwner = LocalLifecycleOwner.current

            LaunchedEffect(lifecycleOwner) {
                lifecycleOwner.repeatOnLifecycle(Lifecycle.State.RESUMED) {
                    viewModel.pendingConfirmations.collect { queue ->
                        if (queue.isNotEmpty()) {
                            val pending = viewModel.consumeNextPendingConfirmation() ?: return@collect
                            runCatching {
                                startActivity(pending.intent)
                            }.onFailure { err ->
                                viewModel.onConfirmationLaunchFailed(
                                    pending.packageId,
                                    err.message ?: err.javaClass.simpleName
                                )
                            }
                        }
                    }
                }
            }

            VibeStoreTheme(
                themeMode = state.settings.themeMode,
                dynamicColor = state.settings.dynamicColor
            ) {
                VibeStoreScreen(
                    state = state,
                    onSearchChange = viewModel::setSearchQuery,
                    onSync = { viewModel.syncCatalog(force = false) },
                    onUpdateAll = viewModel::updateAllOutdated,
                    onInstallOrUpdate = viewModel::installOrUpdate,
                    onLaunchApp = { packageId ->
                        packageManager.getLaunchIntentForPackage(packageId)?.let { intent ->
                            startActivity(intent)
                        }
                    },
                    onOpenSettings = viewModel::setSettingsOpen,
                    onSaveSettings = viewModel::saveSettings,
                    onRequestShizuku = viewModel::requestShizukuPermission,
                    onOpenUnknownSources = {
                        val intent = Intent(
                            Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                            Uri.parse("package:$packageName")
                        )
                        startActivity(intent)
                    },
                    onDismissUnknownSources = viewModel::dismissUnknownSourcesBanner
                )
            }
        }
    }

    override fun onResume() {
        super.onResume()
        viewModel.refreshShizukuStatus()
        viewModel.refreshInstalledPackages()
    }
}
