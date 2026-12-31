package com.vibecoding.prodeskrelay.service

import android.app.NotificationManager
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.os.Build
import android.os.IBinder
import com.vibecoding.prodeskrelay.data.RelayApiClient
import com.vibecoding.prodeskrelay.data.RelaySettingsStore
import com.vibecoding.prodeskrelay.model.NotificationDeduplicator
import com.vibecoding.prodeskrelay.model.RelayJson
import com.vibecoding.prodeskrelay.model.RelaySettings
import com.vibecoding.prodeskrelay.model.isInQuietHours
import com.vibecoding.prodeskrelay.model.itemFromSelf
import com.vibecoding.prodeskrelay.model.itemTargetsDevice
import com.vibecoding.prodeskrelay.model.nextBackoffMillis
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.delay
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import org.json.JSONObject
import java.net.HttpURLConnection
import java.util.Calendar

class RelayForegroundService : Service() {

    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private val api = RelayApiClient()
    private val dedup = NotificationDeduplicator(500)
    private lateinit var store: RelaySettingsStore

    private var listenerJob: Job? = null
    @Volatile private var activeConn: HttpURLConnection? = null
    private var didStartupCatchup = false
    private var lastScreenTimeSyncMs = 0L

    override fun onCreate() {
        super.onCreate()
        store = RelaySettingsStore(applicationContext)
        startInForeground("Starting…")
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_STOP -> {
                stopSelf()
                return START_NOT_STICKY
            }
            ACTION_RECONNECT -> {
                startInForeground("Reconnecting…")
                didStartupCatchup = false
                val prevConn = activeConn
                activeConn = null
                listenerJob?.cancel()
                listenerJob = scope.launch {
                    try {
                        prevConn?.disconnect()
                    } catch (_: Exception) {
                    }
                    runLoop()
                }
                return START_STICKY
            }
        }
        startInForeground("Connecting to LAN relay…")
        if (listenerJob?.isActive != true) {
            listenerJob = scope.launch { runLoop() }
        }
        return START_STICKY
    }

    override fun onTimeout(startId: Int, fgsType: Int) {
        // Android 15+ enforces a 6-hour limit on dataSync foreground services.
        stopSelf()
    }

    override fun onDestroy() {
        val prevConn = activeConn
        activeConn = null
        if (prevConn != null) {
            Thread {
                try {
                    prevConn.disconnect()
                } catch (_: Exception) {
                }
            }.start()
        }
        scope.cancel()
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    private fun startInForeground(statusText: String) {
        val notif = RelayNotifications.buildServiceNotification(this, statusText)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(
                RelayNotifications.SERVICE_NOTIFICATION_ID,
                notif,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC,
            )
        } else {
            startForeground(RelayNotifications.SERVICE_NOTIFICATION_ID, notif)
        }
    }

    private fun updateServiceStatus(statusText: String) {
        val nm = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        nm.notify(
            RelayNotifications.SERVICE_NOTIFICATION_ID,
            RelayNotifications.buildServiceNotification(this, statusText),
        )
    }

    private fun isOnLanEligibleNetwork(): Boolean {
        val cm = getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
        val net = cm.activeNetwork ?: return false
        val caps = cm.getNetworkCapabilities(net) ?: return false
        return caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) ||
            caps.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET) ||
            caps.hasTransport(NetworkCapabilities.TRANSPORT_VPN)
    }

    private suspend fun runLoop() {
        dedup.loadFromJson(store.getNotifiedIdsJson())
        var attempt = 0

        while (scope.isActive) {
            val settings = store.getSettings()
            if (!settings.serviceEnabled) {
                stopSelf()
                return
            }

            if (!isOnLanEligibleNetwork()) {
                updateServiceStatus("Paused (waiting for home Wi-Fi)")
                delay(20_000L)
                continue
            }

            val hour = Calendar.getInstance().get(Calendar.HOUR_OF_DAY)
            try {
                val (conn, reader) = api.openSseConnection(settings)
                activeConn = conn
                attempt = 0
                updateServiceStatus("Listening as ${settings.deviceName}")

                val isStartup = !didStartupCatchup
                didStartupCatchup = true
                catchUpUnread(settings, isStartup)
                maybeSyncScreenTime(settings)

                var eventName = "message"
                val dataBuf = StringBuilder()

                while (scope.isActive) {
                    val line = reader.readLine() ?: break
                    if (line.isEmpty()) {
                        if (dataBuf.isNotEmpty()) {
                            handleSseEvent(eventName, dataBuf.toString(), settings)
                            dataBuf.setLength(0)
                        }
                        eventName = "message"
                    } else if (line.startsWith(":")) {
                        // keepalive comment (~20s) — piggyback 20m Screen Time sync check
                        maybeSyncScreenTime(settings)
                    } else if (line.startsWith("event:")) {
                        eventName = line.substring(6).trim().ifEmpty { "message" }
                    } else if (line.startsWith("data:")) {
                        if (dataBuf.isNotEmpty()) dataBuf.append('\n')
                        dataBuf.append(line.substring(5).trimStart())
                    }
                }
            } catch (e: CancellationException) {
                throw e
            } catch (_: Exception) {
                if (!scope.isActive) break
                val delayMs = nextBackoffMillis(attempt, hour)
                attempt++
                if (isInQuietHours(hour)) {
                    updateServiceStatus("Quiet hours — server asleep (retrying calmly)")
                } else {
                    updateServiceStatus("Reconnecting in ${delayMs / 1000}s…")
                }
                delay(delayMs)
            } finally {
                try {
                    activeConn?.disconnect()
                } catch (_: Exception) {
                }
                activeConn = null
            }
        }
    }

    private suspend fun catchUpUnread(settings: RelaySettings, isStartup: Boolean) {
        try {
            val items = api.listItems(
                settings = settings,
                target = settings.deviceName,
                includeDone = false,
                includeShared = settings.includeShared,
            )
            val fresh = items.filter {
                !it.done &&
                    itemTargetsDevice(it, settings.deviceName, settings.includeShared) &&
                    !itemFromSelf(it, settings.deviceName) &&
                    !dedup.has(it.id)
            }
            if (fresh.isEmpty()) return

            fresh.forEach { dedup.markIfNew(it.id) }
            store.setNotifiedIdsJson(dedup.toJson())

            if (fresh.size == 1) {
                RelayNotifications.postItemNotification(applicationContext, fresh.first())
            } else if (isStartup || fresh.size > 3) {
                RelayNotifications.postCatchupSummary(applicationContext, fresh.size)
            } else {
                fresh.asReversed().forEach {
                    RelayNotifications.postItemNotification(applicationContext, it)
                }
            }
        } catch (e: CancellationException) {
            throw e
        } catch (_: Exception) {
            // Non-fatal; next reconnect retries
        }
    }

    private suspend fun handleSseEvent(eventName: String, rawJson: String, settings: RelaySettings) {
        if (eventName != "item_created") return
        try {
            val obj = JSONObject(rawJson).optJSONObject("item") ?: return
            val item = RelayJson.parseItem(obj)
            if (item.id.isEmpty() || item.done) return
            if (!itemTargetsDevice(item, settings.deviceName, settings.includeShared)) return
            if (itemFromSelf(item, settings.deviceName)) return
            if (!dedup.markIfNew(item.id)) return
            store.setNotifiedIdsJson(dedup.toJson())
            RelayNotifications.postItemNotification(applicationContext, item)
        } catch (e: CancellationException) {
            throw e
        } catch (_: Exception) {
            // Ignore malformed SSE payload
        }
    }

    private suspend fun maybeSyncScreenTime(settings: RelaySettings) {
        if (!settings.screentimeEnabled) return
        val now = System.currentTimeMillis()
        if (now - lastScreenTimeSyncMs < SCREENTIME_INTERVAL_MS) return
        lastScreenTimeSyncMs = now
        try {
            com.vibecoding.prodeskrelay.screentime.ScreenTimeSyncHelper.syncOnce(
                context = applicationContext,
                settings = settings,
                store = store,
                api = api,
                lookbackDays = 7,
                force = false,
            )
        } catch (e: CancellationException) {
            throw e
        } catch (_: Exception) {
            // Retry on next interval
        }
    }

    companion object {
        const val ACTION_STOP = "com.vibecoding.prodeskrelay.STOP_SERVICE"
        const val ACTION_RECONNECT = "com.vibecoding.prodeskrelay.RECONNECT_SERVICE"
        private const val SCREENTIME_INTERVAL_MS = 20L * 60L * 1000L

        fun start(context: Context) {
            val intent = Intent(context, RelayForegroundService::class.java)
            context.startForegroundService(intent)
        }

        fun reconnect(context: Context) {
            val intent = Intent(context, RelayForegroundService::class.java).apply {
                action = ACTION_RECONNECT
            }
            context.startForegroundService(intent)
        }

        fun stop(context: Context) {
            val intent = Intent(context, RelayForegroundService::class.java).apply {
                action = ACTION_STOP
            }
            context.startService(intent)
        }
    }
}
