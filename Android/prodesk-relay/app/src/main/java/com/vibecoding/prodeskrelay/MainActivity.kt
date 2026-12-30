package com.vibecoding.prodeskrelay

import android.Manifest
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.activity.viewModels
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.core.content.ContextCompat
import com.vibecoding.prodeskrelay.service.RelayNotifications
import com.vibecoding.prodeskrelay.ui.RelayApp
import com.vibecoding.prodeskrelay.ui.RelayViewModel
import com.vibecoding.prodeskrelay.ui.theme.ProDeskRelayTheme

class MainActivity : ComponentActivity() {
    private val viewModel: RelayViewModel by viewModels()

    private val notifPermLauncher = registerForActivityResult(
        ActivityResultContracts.RequestPermission(),
    ) { _ ->
        // Foreground service continues running regardless; notifications appear once granted.
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        RelayNotifications.ensureChannels(this)
        maybeRequestNotificationPermission()

        setContent {
            val state by viewModel.state.collectAsState()
            ProDeskRelayTheme(
                themeMode = state.settings.themeMode,
                dynamicColor = state.settings.dynamicColor,
            ) {
                RelayApp(
                    state = state,
                    viewModel = viewModel,
                    onRequestNotificationPermission = ::maybeRequestNotificationPermission,
                )
            }
        }
    }

    override fun onResume() {
        super.onResume()
        viewModel.refresh(silent = true)
    }

    private fun maybeRequestNotificationPermission() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            val granted = ContextCompat.checkSelfPermission(
                this,
                Manifest.permission.POST_NOTIFICATIONS,
            ) == PackageManager.PERMISSION_GRANTED
            if (!granted) {
                notifPermLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
            }
        }
    }
}
