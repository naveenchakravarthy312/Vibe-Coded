package com.vibecoding.prodeskrelay.service

import android.app.NotificationManager
import android.content.BroadcastReceiver
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.os.Handler
import android.os.Looper
import android.widget.Toast
import com.vibecoding.prodeskrelay.data.RelayApiClient
import com.vibecoding.prodeskrelay.data.RelaySettingsStore
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.launch

class NotificationActionReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val action = intent.action ?: return
        val itemId = intent.getStringExtra(RelayNotifications.EXTRA_ITEM_ID) ?: ""
        val content = intent.getStringExtra(RelayNotifications.EXTRA_CONTENT) ?: ""
        val fileName = intent.getStringExtra(RelayNotifications.EXTRA_FILE_NAME) ?: "relay-file"
        val fileMime = intent.getStringExtra(RelayNotifications.EXTRA_FILE_MIME) ?: "application/octet-stream"
        val notifId = intent.getIntExtra(RelayNotifications.EXTRA_NOTIF_ID, -1)

        val mainHandler = Handler(Looper.getMainLooper())
        fun showToast(msg: String) {
            mainHandler.post { Toast.makeText(context.applicationContext, msg, Toast.LENGTH_SHORT).show() }
        }

        if (action == RelayNotifications.ACTION_COPY) {
            if (content.isNotBlank()) {
                val cm = context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                cm.setPrimaryClip(ClipData.newPlainText("ProDesk Relay", content))
                showToast("Copied to clipboard")
            }
            return
        }

        val pending = goAsync()
        val appCtx = context.applicationContext
        val scope = CoroutineScope(SupervisorJob() + Dispatchers.IO)
        scope.launch {
            try {
                val settings = RelaySettingsStore(appCtx).getSettings()
                val api = RelayApiClient()
                when (action) {
                    RelayNotifications.ACTION_DONE -> {
                        if (itemId.isNotEmpty()) {
                            api.markDone(settings, itemId, true)
                            cancelNotification(appCtx, notifId)
                            showToast("Marked done")
                        }
                    }
                    RelayNotifications.ACTION_SAVE -> {
                        if (itemId.isNotEmpty()) {
                            val saved = api.downloadFileToDownloads(appCtx, settings, itemId, fileName, fileMime)
                            showToast("Saved to $saved")
                        }
                    }
                    RelayNotifications.ACTION_YTDLP -> {
                        if (itemId.isNotEmpty()) {
                            val msg = api.sendToYtDlp(settings, itemId)
                            showToast(msg)
                        }
                    }
                }
            } catch (e: Exception) {
                showToast(e.message ?: "Action failed")
            } finally {
                pending.finish()
            }
        }
    }

    private fun cancelNotification(context: Context, notifId: Int) {
        if (notifId > 0) {
            val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            nm.cancel(notifId)
        }
    }
}
