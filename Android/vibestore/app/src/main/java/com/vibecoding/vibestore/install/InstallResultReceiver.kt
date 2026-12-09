package com.vibecoding.vibestore.install

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageInstaller
import android.os.Build
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.asSharedFlow

data class InstallResultEvent(
    val packageId: String,
    val status: Int,
    val message: String,
    val confirmIntent: Intent?
)

object InstallEventBus {
    private val _events = MutableSharedFlow<InstallResultEvent>(extraBufferCapacity = 16)
    val events = _events.asSharedFlow()

    fun emit(event: InstallResultEvent) {
        _events.tryEmit(event)
    }
}

class InstallResultReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val status = intent.getIntExtra(
            PackageInstaller.EXTRA_STATUS,
            PackageInstaller.STATUS_FAILURE
        )
        val packageId = intent.getStringExtra(EXTRA_TARGET_PACKAGE).orEmpty()
        val message = intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE).orEmpty()
        val confirmIntent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            intent.getParcelableExtra(Intent.EXTRA_INTENT, Intent::class.java)
        } else {
            @Suppress("DEPRECATION")
            intent.getParcelableExtra(Intent.EXTRA_INTENT)
        }
        InstallEventBus.emit(
            InstallResultEvent(
                packageId = packageId,
                status = status,
                message = message,
                confirmIntent = confirmIntent
            )
        )
    }

    companion object {
        const val ACTION_INSTALL_COMMIT = "com.vibecoding.vibestore.ACTION_INSTALL_COMMIT"
        const val EXTRA_TARGET_PACKAGE = "extra_target_package"
    }
}
