package com.vibecoding.prodeskrelay.data

import android.content.ContentValues
import android.content.Context
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import android.provider.OpenableColumns
import com.vibecoding.prodeskrelay.model.RelayDevice
import com.vibecoding.prodeskrelay.model.RelayItem
import com.vibecoding.prodeskrelay.model.RelayJson
import com.vibecoding.prodeskrelay.model.RelaySettings
import com.vibecoding.prodeskrelay.model.sanitizeFilename
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.io.BufferedReader
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.FileOutputStream
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import java.net.URLEncoder
import java.nio.charset.StandardCharsets
import java.util.UUID

class RelayApiClient {

    private fun openConnection(
        settings: RelaySettings,
        path: String,
        method: String = "GET",
        connectTimeoutMs: Int = 6_000,
        readTimeoutMs: Int = 12_000,
    ): HttpURLConnection {
        val url = URL("${settings.normalizedServerUrl}$path")
        val conn = (url.openConnection() as HttpURLConnection).apply {
            requestMethod = method
            connectTimeout = connectTimeoutMs
            readTimeout = readTimeoutMs
            useCaches = false
            if (settings.token.isNotBlank()) {
                setRequestProperty("Authorization", "Bearer ${settings.token.trim()}")
            }
        }
        return conn
    }

    private fun readBodyAndCheck(conn: HttpURLConnection): String {
        val code = conn.responseCode
        val stream = if (code in 200..299) conn.inputStream else conn.errorStream
        val text = stream?.bufferedReader(StandardCharsets.UTF_8)?.use { it.readText() } ?: ""
        if (code !in 200..299) {
            val msg = try {
                val obj = JSONObject(text)
                obj.optString("error").ifBlank { obj.optString("message") }.ifBlank { "HTTP $code" }
            } catch (_: Exception) {
                if (text.isNotBlank()) text.take(180) else "HTTP $code"
            }
            throw IllegalStateException(msg)
        }
        return text
    }

    private fun requestJson(
        settings: RelaySettings,
        path: String,
        method: String = "GET",
        body: JSONObject? = null,
    ): String {
        val conn = openConnection(settings, path, method)
        return try {
            if (body != null) {
                conn.doOutput = true
                conn.setRequestProperty("Content-Type", "application/json; charset=utf-8")
                val bytes = body.toString().toByteArray(StandardCharsets.UTF_8)
                conn.setFixedLengthStreamingMode(bytes.size)
                conn.outputStream.use { it.write(bytes) }
            }
            readBodyAndCheck(conn)
        } finally {
            conn.disconnect()
        }
    }

    suspend fun checkHealth(settings: RelaySettings): Boolean = withContext(Dispatchers.IO) {
        val conn = openConnection(settings, "/api/health", connectTimeoutMs = 3_500, readTimeoutMs = 3_500)
        try {
            conn.responseCode in 200..299
        } catch (_: Exception) {
            false
        } finally {
            conn.disconnect()
        }
    }

    suspend fun listItems(
        settings: RelaySettings,
        target: String = "",
        includeDone: Boolean = false,
        includeShared: Boolean = settings.includeShared,
    ): List<RelayItem> = withContext(Dispatchers.IO) {
        val params = buildString {
            append("?include_done=").append(if (includeDone) "1" else "0")
            append("&include_shared=").append(if (includeShared) "1" else "0")
            if (target.isNotBlank()) {
                append("&target=").append(URLEncoder.encode(target, "UTF-8"))
            }
        }
        val raw = requestJson(settings, "/api/items$params")
        RelayJson.parseItems(raw)
    }

    suspend fun listDevices(settings: RelaySettings, refresh: Boolean = false): List<RelayDevice> =
        withContext(Dispatchers.IO) {
            val suffix = if (refresh) "?refresh=1" else ""
            val raw = requestJson(settings, "/api/devices$suffix")
            RelayJson.parseDevices(raw)
        }

    suspend fun sendText(
        settings: RelaySettings,
        target: String,
        content: String,
        pinned: Boolean = false,
    ): RelayItem = withContext(Dispatchers.IO) {
        val payload = JSONObject().apply {
            put("content", content.trim())
            put("sender_device", settings.deviceName)
            put("target_device", target)
            put("pinned", pinned)
        }
        val raw = requestJson(settings, "/api/items", method = "POST", body = payload)
        RelayJson.parseItem(JSONObject(raw).getJSONObject("item"))
    }

    suspend fun sendFileFromUri(
        context: Context,
        settings: RelaySettings,
        target: String,
        uri: Uri,
        note: String = "",
        pinned: Boolean = false,
    ): RelayItem = withContext(Dispatchers.IO) {
        val resolver = context.contentResolver
        var displayName = "upload"
        resolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { cursor ->
            if (cursor.moveToFirst()) {
                val idx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                if (idx >= 0) displayName = cursor.getString(idx) ?: displayName
            }
        }
        val safeName = sanitizeFilename(displayName).replace("\"", "_")
        val mime = resolver.getType(uri) ?: "application/octet-stream"
        val maxBytes = 55L * 1024L * 1024L
        val fileBytes = resolver.openInputStream(uri)?.use { input ->
            val buf = ByteArrayOutputStream()
            val tmp = ByteArray(16 * 1024)
            var total = 0L
            while (true) {
                val n = input.read(tmp)
                if (n <= 0) break
                total += n
                if (total > maxBytes) {
                    throw IllegalStateException("File exceeds 55 MB upload guard.")
                }
                buf.write(tmp, 0, n)
            }
            buf.toByteArray()
        } ?: throw IllegalStateException("Could not read shared file.")

        val boundary = "----ProDeskRelayAndroid${UUID.randomUUID().toString().replace("-", "")}"
        val encodedName = URLEncoder.encode(safeName, "UTF-8").replace("+", "%20")

        val conn = openConnection(
            settings,
            "/api/items",
            method = "POST",
            connectTimeoutMs = 10_000,
            readTimeoutMs = 60_000,
        )
        try {
            conn.doOutput = true
            conn.setRequestProperty("Content-Type", "multipart/form-data; boundary=$boundary")
            conn.outputStream.use { out ->
                fun writeField(name: String, value: String) {
                    val part = buildString {
                        append("--").append(boundary).append("\r\n")
                        append("Content-Disposition: form-data; name=\"").append(name).append("\"\r\n\r\n")
                        append(value).append("\r\n")
                    }
                    out.write(part.toByteArray(StandardCharsets.UTF_8))
                }
                writeField("content", note)
                writeField("sender_device", settings.deviceName)
                writeField("target_device", target)
                writeField("pinned", if (pinned) "1" else "0")

                val header = buildString {
                    append("--").append(boundary).append("\r\n")
                    append("Content-Disposition: form-data; name=\"file\"; filename=\"")
                    append(safeName)
                    append("\"; filename*=UTF-8''").append(encodedName).append("\r\n")
                    append("Content-Type: ").append(mime).append("\r\n\r\n")
                }
                out.write(header.toByteArray(StandardCharsets.UTF_8))
                out.write(fileBytes)
                out.write("\r\n--$boundary--\r\n".toByteArray(StandardCharsets.UTF_8))
            }
            val raw = readBodyAndCheck(conn)
            RelayJson.parseItem(JSONObject(raw).getJSONObject("item"))
        } finally {
            conn.disconnect()
        }
    }

    suspend fun markDone(settings: RelaySettings, itemId: String, done: Boolean = true): RelayItem =
        withContext(Dispatchers.IO) {
            val encoded = URLEncoder.encode(itemId, "UTF-8")
            val body = JSONObject().put("done", done)
            val raw = requestJson(settings, "/api/items/$encoded/done", method = "POST", body = body)
            RelayJson.parseItem(JSONObject(raw).getJSONObject("item"))
        }

    suspend fun setPinned(settings: RelaySettings, itemId: String, pinned: Boolean): RelayItem =
        withContext(Dispatchers.IO) {
            val encoded = URLEncoder.encode(itemId, "UTF-8")
            val body = JSONObject().put("pinned", pinned)
            val raw = requestJson(settings, "/api/items/$encoded/pin", method = "POST", body = body)
            RelayJson.parseItem(JSONObject(raw).getJSONObject("item"))
        }

    suspend fun deleteItem(settings: RelaySettings, itemId: String) = withContext(Dispatchers.IO) {
        val encoded = URLEncoder.encode(itemId, "UTF-8")
        requestJson(settings, "/api/items/$encoded", method = "DELETE")
    }

    suspend fun sendToYtDlp(settings: RelaySettings, itemId: String): String = withContext(Dispatchers.IO) {
        val encoded = URLEncoder.encode(itemId, "UTF-8")
        val raw = requestJson(settings, "/api/items/$encoded/ytdlp", method = "POST", body = JSONObject())
        JSONObject(raw).optString("message", "Sent to YT-Downloader-Web")
    }

    suspend fun wakeDevice(settings: RelaySettings, deviceId: String): String = withContext(Dispatchers.IO) {
        val encoded = URLEncoder.encode(deviceId, "UTF-8")
        val raw = requestJson(settings, "/api/devices/$encoded/wake", method = "POST", body = JSONObject())
        val obj = JSONObject(raw)
        "Wake packet sent to ${obj.optString("device_name", deviceId)}"
    }

    suspend fun postScreenTime(
        settings: RelaySettings,
        days: List<com.vibecoding.prodeskrelay.screentime.DayScreenTimeSnapshot>,
        source: String = "android_usage_stats",
    ): List<String> = withContext(Dispatchers.IO) {
        val body = JSONObject().apply {
            put("device_name", settings.deviceName)
            put("source", source)
            put(
                "days",
                org.json.JSONArray().apply {
                    days.forEach { put(it.toJson()) }
                },
            )
        }
        val raw = requestJson(settings, "/api/screentime", method = "POST", body = body)
        val arr = JSONObject(raw).optJSONArray("dates") ?: return@withContext emptyList()
        (0 until arr.length()).map { arr.optString(it) }
    }

    suspend fun getScreenTime(
        settings: RelaySettings,
        days: Int = 1,
        date: String = "",
        device: String = "",
    ): com.vibecoding.prodeskrelay.model.ScreenTimeReport = withContext(Dispatchers.IO) {
        val qs = buildString {
            append("?days=").append(days)
            if (date.isNotBlank()) append("&date=").append(URLEncoder.encode(date, "UTF-8"))
            if (device.isNotBlank()) append("&device=").append(URLEncoder.encode(device, "UTF-8"))
        }
        val raw = requestJson(settings, "/api/screentime$qs")
        RelayJson.parseScreenTimeReport(raw)
    }

    suspend fun downloadFileToDownloads(
        context: Context,
        settings: RelaySettings,
        itemId: String,
        fileName: String,
        mimeType: String,
    ): String = withContext(Dispatchers.IO) {
        val safeName = sanitizeFilename(fileName)
        val mime = mimeType.ifBlank { "application/octet-stream" }
        val encodedId = URLEncoder.encode(itemId, "UTF-8")
        val conn = openConnection(
            settings,
            "/api/files/$encodedId",
            method = "GET",
            connectTimeoutMs = 10_000,
            readTimeoutMs = 60_000,
        )
        try {
            if (conn.responseCode !in 200..299) {
                throw IllegalStateException("Download failed (HTTP ${conn.responseCode})")
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                val values = ContentValues().apply {
                    put(MediaStore.Downloads.DISPLAY_NAME, safeName)
                    put(MediaStore.Downloads.MIME_TYPE, mime)
                    put(MediaStore.Downloads.RELATIVE_PATH, "${Environment.DIRECTORY_DOWNLOADS}/ProDeskRelay")
                    put(MediaStore.Downloads.IS_PENDING, 1)
                }
                val resolver = context.contentResolver
                val uri = resolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, values)
                    ?: throw IllegalStateException("Could not create Downloads entry.")
                try {
                    resolver.openOutputStream(uri)?.use { out ->
                        conn.inputStream.copyTo(out)
                    } ?: throw IllegalStateException("Could not open Downloads output stream.")
                    values.clear()
                    values.put(MediaStore.Downloads.IS_PENDING, 0)
                    resolver.update(uri, values, null, null)
                } catch (e: Exception) {
                    resolver.delete(uri, null, null)
                    throw e
                }
                "Downloads/ProDeskRelay/$safeName"
            } else {
                @Suppress("DEPRECATION")
                val dir = File(
                    Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS),
                    "ProDeskRelay",
                )
                dir.mkdirs()
                val outFile = File(dir, safeName)
                FileOutputStream(outFile).use { out ->
                    conn.inputStream.copyTo(out)
                }
                outFile.absolutePath
            }
        } finally {
            conn.disconnect()
        }
    }

    /**
     * Opens a long-lived SSE stream to `/api/events`. Caller must close [conn] in finally block.
     */
    fun openSseConnection(settings: RelaySettings): Pair<HttpURLConnection, BufferedReader> {
        val conn = openConnection(
            settings,
            "/api/events",
            method = "GET",
            connectTimeoutMs = 8_000,
            readTimeoutMs = 45_000,
        ).apply {
            setRequestProperty("Accept", "text/event-stream")
        }
        if (conn.responseCode !in 200..299) {
            val code = conn.responseCode
            conn.disconnect()
            throw IllegalStateException("SSE HTTP $code")
        }
        val reader = BufferedReader(InputStreamReader(conn.inputStream, StandardCharsets.UTF_8))
        return conn to reader
    }
}
