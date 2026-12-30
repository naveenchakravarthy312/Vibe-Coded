package com.vibecoding.prodeskrelay.service

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import androidx.core.app.NotificationCompat
import com.vibecoding.prodeskrelay.MainActivity
import com.vibecoding.prodeskrelay.R
import com.vibecoding.prodeskrelay.model.RelayItem
import com.vibecoding.prodeskrelay.model.isHttpUrl
import kotlin.math.abs

object RelayNotifications {
    const val CHANNEL_SERVICE = "relay_service"
    const val CHANNEL_INBOX = "relay_inbox"
    const val SERVICE_NOTIFICATION_ID = 1001

    const val ACTION_COPY = "com.vibecoding.prodeskrelay.ACTION_COPY"
    const val ACTION_DONE = "com.vibecoding.prodeskrelay.ACTION_DONE"
    const val ACTION_SAVE = "com.vibecoding.prodeskrelay.ACTION_SAVE"
    const val ACTION_YTDLP = "com.vibecoding.prodeskrelay.ACTION_YTDLP"

    const val EXTRA_ITEM_ID = "extra_item_id"
    const val EXTRA_CONTENT = "extra_content"
    const val EXTRA_FILE_NAME = "extra_file_name"
    const val EXTRA_FILE_MIME = "extra_file_mime"
    const val EXTRA_NOTIF_ID = "extra_notif_id"

    fun ensureChannels(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

        val serviceCh = NotificationChannel(
            CHANNEL_SERVICE,
            context.getString(R.string.channel_service_name),
            NotificationManager.IMPORTANCE_LOW,
        ).apply {
            description = context.getString(R.string.channel_service_desc)
            setShowBadge(false)
        }

        val inboxCh = NotificationChannel(
            CHANNEL_INBOX,
            context.getString(R.string.channel_inbox_name),
            NotificationManager.IMPORTANCE_DEFAULT,
        ).apply {
            description = context.getString(R.string.channel_inbox_desc)
        }

        nm.createNotificationChannel(serviceCh)
        nm.createNotificationChannel(inboxCh)
    }

    fun buildServiceNotification(context: Context, statusText: String): Notification {
        ensureChannels(context)
        val openIntent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val pi = PendingIntent.getActivity(
            context,
            0,
            openIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        return NotificationCompat.Builder(context, CHANNEL_SERVICE)
            .setSmallIcon(R.drawable.ic_relay_notify)
            .setContentTitle("ProDesk Relay")
            .setContentText(statusText)
            .setOngoing(true)
            .setSilent(true)
            .setContentIntent(pi)
            .setCategory(NotificationCompat.CATEGORY_SERVICE)
            .build()
    }

    fun postItemNotification(context: Context, item: RelayItem) {
        ensureChannels(context)
        val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        val notifId = 2000 + abs(item.id.hashCode() % 50_000)

        val openAppIntent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val contentPi = PendingIntent.getActivity(
            context,
            notifId,
            openAppIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val bodyText = when (item.kind) {
            "file" -> buildString {
                append("File: ").append(item.fileName.ifBlank { "attachment" })
                if (item.content.isNotBlank()) append(" — ").append(item.content)
            }
            else -> item.content
        }.take(260)

        val builder = NotificationCompat.Builder(context, CHANNEL_INBOX)
            .setSmallIcon(R.drawable.ic_relay_notify)
            .setContentTitle("From ${item.senderDevice}")
            .setContentText(bodyText)
            .setStyle(NotificationCompat.BigTextStyle().bigText(bodyText))
            .setAutoCancel(true)
            .setContentIntent(contentPi)
            .setCategory(NotificationCompat.CATEGORY_MESSAGE)

        fun actionBroadcast(action: String, reqOffset: Int): PendingIntent {
            val intent = Intent(context, NotificationActionReceiver::class.java).apply {
                this.action = action
                putExtra(EXTRA_ITEM_ID, item.id)
                putExtra(EXTRA_CONTENT, item.content)
                putExtra(EXTRA_FILE_NAME, item.fileName)
                putExtra(EXTRA_FILE_MIME, item.fileMime)
                putExtra(EXTRA_NOTIF_ID, notifId)
            }
            return PendingIntent.getBroadcast(
                context,
                notifId * 10 + reqOffset,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
        }

        var actionCount = 0
        if (item.content.isNotBlank() && !item.isYoutube && actionCount < 3) {
            builder.addAction(0, "Copy", actionBroadcast(ACTION_COPY, 1))
            actionCount++
        }
        if (item.kind == "url" && isHttpUrl(item.content) && actionCount < 3) {
            val openUrlIntent = Intent(Intent.ACTION_VIEW, Uri.parse(item.content.trim())).apply {
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            val openUrlPi = PendingIntent.getActivity(
                context,
                notifId * 10 + 2,
                openUrlIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
            builder.addAction(0, "Open", openUrlPi)
            actionCount++
        }
        if (item.kind == "file" && item.hasFile && actionCount < 3) {
            builder.addAction(0, "Save", actionBroadcast(ACTION_SAVE, 3))
            actionCount++
        }
        if (item.isYoutube && actionCount < 3) {
            builder.addAction(0, "YT-DLP", actionBroadcast(ACTION_YTDLP, 4))
            actionCount++
        }
        if (actionCount < 3) {
            builder.addAction(0, "Done", actionBroadcast(ACTION_DONE, 5))
        }

        nm.notify(notifId, builder.build())
    }

    fun postCatchupSummary(context: Context, count: Int) {
        ensureChannels(context)
        val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        val openAppIntent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val pi = PendingIntent.getActivity(
            context,
            1999,
            openAppIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        val notif = NotificationCompat.Builder(context, CHANNEL_INBOX)
            .setSmallIcon(R.drawable.ic_relay_notify)
            .setContentTitle("$count unread Relay drops")
            .setContentText("Queued while this device was offline. Tap to open inbox.")
            .setAutoCancel(true)
            .setContentIntent(pi)
            .build()
        nm.notify(1999, notif)
    }
}
