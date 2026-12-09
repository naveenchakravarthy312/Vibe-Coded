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
import androidx.lifecycle.compose.collectAsStateWithLifecycle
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

            LaunchedEffect(Unit) {
                viewModel.confirmIntentEvents.collect { confirmIntent ->
                    runCatching {
                        startActivity(confirmIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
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
                    onSync = viewModel::syncCatalog,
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
