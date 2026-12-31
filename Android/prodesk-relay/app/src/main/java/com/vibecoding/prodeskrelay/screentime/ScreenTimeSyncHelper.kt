package com.vibecoding.prodeskrelay.screentime

import android.content.Context
import com.vibecoding.prodeskrelay.data.RelayApiClient
import com.vibecoding.prodeskrelay.data.RelaySettingsStore
import com.vibecoding.prodeskrelay.model.RelaySettings
import org.json.JSONObject
import java.time.Instant

data class ScreenTimeSyncResult(
    val synced: Boolean,
    val message: String,
    val uploadedDates: List<String> = emptyList(),
)

object ScreenTimeSyncHelper {
    suspend fun syncOnce(
        context: Context,
        settings: RelaySettings,
        store: RelaySettingsStore,
        api: RelayApiClient,
        lookbackDays: Int = 7,
        force: Boolean = false,
    ): ScreenTimeSyncResult {
        if (!ScreenTimeCollector.hasUsageAccess(context)) {
            return ScreenTimeSyncResult(false, "Usage Access permission not granted")
        }
        val snapshots = ScreenTimeCollector.collectRecentDays(context, lookbackDays = lookbackDays)
        if (snapshots.isEmpty()) {
            return ScreenTimeSyncResult(false, "No usage events found")
        }

        val prevJson = store.getScreenTimeHashesJson()
        val prevMap = HashMap<String, String>()
        try {
            val obj = JSONObject(prevJson)
            obj.keys().forEach { k -> prevMap[k] = obj.optString(k) }
        } catch (_: Exception) {
        }

        val pending = ArrayList<DayScreenTimeSnapshot>()
        val nextHashes = HashMap<String, String>(prevMap)
        for (day in snapshots) {
            val hash = day.contentHash()
            if (force || prevMap[day.date] != hash) {
                pending.add(day)
                nextHashes[day.date] = hash
            }
        }

        if (pending.isEmpty()) {
            return ScreenTimeSyncResult(false, "Screen time already up to date")
        }

        val uploaded = api.postScreenTime(settings, pending, source = "android_usage_stats")
        val trimmedKeys = nextHashes.keys.sorted().takeLast(60)
        val outJson = JSONObject()
        trimmedKeys.forEach { k -> outJson.put(k, nextHashes[k]) }
        store.setScreenTimeHashesJson(outJson.toString())
        store.setScreenTimeLastSync(Instant.now().toString())
        return ScreenTimeSyncResult(true, "Synced ${uploaded.size} day(s)", uploaded)
    }
}
