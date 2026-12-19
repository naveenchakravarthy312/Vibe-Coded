package com.example

import android.content.Context
import androidx.test.core.app.ApplicationProvider
import com.example.data.model.TimeFormatter
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [36])
class ExampleRobolectricTest {

    @Test
    fun `read string from context`() {
        val context = ApplicationProvider.getApplicationContext<Context>()
        val appName = context.getString(R.string.app_name)
        assertEquals("Rally Timer", appName)
    }

    @Test
    fun `time formatter correctly parses and formats rally times`() {
        val millis = TimeFormatter.parseToMillis(3, 42, 854)
        val formatted = TimeFormatter.formatMillis(millis)
        assertEquals("03:42.854", formatted)
    }

    @Test
    fun `time formatter formats delta times with sign and seconds`() {
        val deltaPositive = TimeFormatter.formatDelta(1250)
        assertEquals("+01.250s", deltaPositive)

        val deltaNegative = TimeFormatter.formatDelta(-530)
        assertEquals("-00.530s", deltaNegative)

        val deltaZero = TimeFormatter.formatDelta(0L)
        assertEquals("+00.000s", deltaZero)

        val deltaOverMinute = TimeFormatter.formatDelta(65000L)
        assertEquals("+01:05.000", deltaOverMinute)

        val deltaNegativeMinute = TimeFormatter.formatDelta(-75200L)
        assertEquals("-01:15.200", deltaNegativeMinute)
    }

    @Test
    fun `theme modes include system, light, dark, and amoled`() {
        val modes = com.example.ui.theme.AppThemeMode.entries.map { it.name }
        assertEquals(listOf("SYSTEM", "LIGHT", "DARK", "AMOLED"), modes)
    }

    @Test
    fun `wrc 7 stage list contains exactly 13 locations and 52 total stages`() {
        val rallies = com.example.data.model.RallyPresets.RALLIES
        assertEquals(13, rallies.size)
        val totalStages = rallies.sumOf { it.stages.size }
        assertEquals(52, totalStages)

        // Verify Monte Carlo stages
        val mc = rallies.first { it.id == "monte_carlo" }
        assertEquals(
            listOf(
                "Agnières en Devoluy - Le Motty",
                "La Bollène-Vésubie - Peïra Cava",
                "Aspres les Corps - Chaillol",
                "Luceram - Col St Roch"
            ),
            mc.stages.map { it.name }
        )

        // Verify Sweden stages
        val swe = rallies.first { it.id == "sweden" }
        assertEquals(
            listOf("Torsby", "Vargåsen", "Knon", "Karlstad"),
            swe.stages.map { it.name }
        )

        // Verify Mexico stages
        val mex = rallies.first { it.id == "mexico" }
        assertEquals(
            listOf("Media Luna", "Ibarrilla", "El Chocolate", "Autódromo de León"),
            mex.stages.map { it.name }
        )

        // Verify Tour de Corse stages
        val cor = rallies.first { it.id == "corsica" }
        assertEquals(
            listOf(
                "Pietrosella - Albitreccia",
                "Novella",
                "La Porta - Valle di Rostino",
                "Antisanti - Poggio di Nazza"
            ),
            cor.stages.map { it.name }
        )

        // Verify Argentina stages
        val arg = rallies.first { it.id == "argentina" }
        assertEquals(
            listOf(
                "Amboy - Santa Monica",
                "El Condor - Copina",
                "Los Gigantes - Cantera El Condor",
                "Parque Tematico"
            ),
            arg.stages.map { it.name }
        )

        // Verify Portugal stages
        val por = rallies.first { it.id == "portugal" }
        assertEquals(
            listOf("Viana do Castelo", "Fafe", "Amarante", "Lousada"),
            por.stages.map { it.name }
        )

        // Verify Sardegna stages
        val ita = rallies.first { it.id == "sardinia" }
        assertEquals(
            listOf("Olmedo Monte Baranta", "Monte Lerno", "Monti di Ala", "Ittiri Arena"),
            ita.stages.map { it.name }
        )

        // Verify Poland stages
        val pol = rallies.first { it.id == "poland" }
        assertEquals(
            listOf("Chmielewo", "Baranowo", "Kruklanki", "Mikolajki Arena"),
            pol.stages.map { it.name }
        )

        // Verify Finland stages
        val fin = rallies.first { it.id == "finland" }
        assertEquals(
            listOf("Ouninpohja", "Horkka", "Päijälä", "Harju"),
            fin.stages.map { it.name }
        )

        // Verify Germany stages
        val ger = rallies.first { it.id == "germany" }
        assertEquals(
            listOf("Freisen-Westrich", "Grafschaft", "Mittelmosel", "Arena Panzerplatte"),
            ger.stages.map { it.name }
        )

        // Verify Spain stages
        val esp = rallies.first { it.id == "spain" }
        assertEquals(
            listOf("Bot", "La Figuera", "El Montmell", "Barcelona"),
            esp.stages.map { it.name }
        )

        // Verify Wales stages
        val gb = rallies.first { it.id == "wales" }
        assertEquals(
            listOf("Hafren", "Great Orme", "Hafren 2", "Dyfi"),
            gb.stages.map { it.name }
        )

        // Verify Australia stages
        val aus = rallies.first { it.id == "australia" }
        assertEquals(
            listOf("Baker's Creek", "Nambucca", "Valla 16", "Coffs"),
            aus.stages.map { it.name }
        )

        // Verify every rally has an Epic Stage
        rallies.forEach { rally ->
            val epicStages = rally.stages.filter { it.isEpicStage }
            assertEquals("Rally ${rally.name} should have 1 Epic Stage", 1, epicStages.size)
        }
    }

    @Test
    fun `stage session config correctly initializes with default active rally and stage`() {
        val config = com.example.data.preferences.StageSessionConfig()
        assertEquals("monte_carlo", config.rallyId)
        assertEquals("Agnières en Devoluy - Le Motty", config.stageName)
        assertEquals("🇲🇨", config.flag)
        assertEquals(true, config.stickyEnabled)
    }

    @Test
    fun `stage session correctly identifies epic and super special stages`() {
        val epicConfig = com.example.data.preferences.StageSessionConfig(
            rallyId = "poland",
            stageName = "Kruklanki"
        )
        assertEquals(true, epicConfig.isEpicStage)
        assertEquals(false, epicConfig.isSuperSpecialStage)

        val sssConfig = com.example.data.preferences.StageSessionConfig(
            rallyId = "poland",
            stageName = "Mikolajki Arena"
        )
        assertEquals(false, sssConfig.isEpicStage)
        assertEquals(true, sssConfig.isSuperSpecialStage)
        assertEquals(true, sssConfig.pcSyncEnabled)
    }

    @Test
    fun `stage preset matcher resolves diacritic stripped OCR stage names and car classes`() {
        val finMatch = com.example.data.sync.StagePresetMatcher.matchStage(
            rallyId = null,
            rallyName = null,
            stageName = "Paijala"
        )
        assertEquals("finland", finMatch?.first?.id)
        assertEquals("Päijälä", finMatch?.second?.name)

        val sweMatch = com.example.data.sync.StagePresetMatcher.matchStage(
            rallyId = null,
            rallyName = "Rally Sweden",
            stageName = "Vargasen"
        )
        assertEquals("sweden", sweMatch?.first?.id)
        assertEquals("Vargåsen", sweMatch?.second?.name)

        val mcMatch = com.example.data.sync.StagePresetMatcher.matchStage(
            rallyId = null,
            rallyName = null,
            stageName = "Agnieres en Devoluy - Le Motty"
        )
        assertEquals("monte_carlo", mcMatch?.first?.id)
        assertEquals("Agnières en Devoluy - Le Motty", mcMatch?.second?.name)

        assertEquals(
            "WRC (Premier)",
            com.example.data.sync.StagePresetMatcher.resolveCarClass("Toyota Yaris WRC", null)
        )
        assertEquals(
            "WRC 2 (R5)",
            com.example.data.sync.StagePresetMatcher.resolveCarClass("Skoda Fabia R5", null)
        )
    }

    @Test
    fun `lan sync server handles health check and stage time POST requests`() {
        val scope = kotlinx.coroutines.CoroutineScope(
            kotlinx.coroutines.SupervisorJob() + kotlinx.coroutines.Dispatchers.IO
        )
        val received = mutableListOf<com.example.data.sync.StageTimePayload>()
        val server = com.example.data.sync.LanSyncServer(
            requestedHttpPort = 0,
            discoveryPort = -1,
            appVersion = "1.1.0",
            deviceNameProvider = { "TestPhone" },
            healthInfoProvider = { org.json.JSONObject().put("recordCount", received.size) },
            recordsJsonProvider = { "[]" },
            onStageTimeReceived = { payload ->
                if (received.any { it.dedupeKey != null && it.dedupeKey == payload.dedupeKey }) {
                    com.example.data.sync.SyncHandleResult(
                        status = "duplicate",
                        stageName = payload.stageName ?: "",
                        formattedTime = TimeFormatter.formatMillis(payload.timeMillis),
                        message = "Duplicate"
                    )
                } else {
                    received.add(payload)
                    com.example.data.sync.SyncHandleResult(
                        status = "saved",
                        recordId = received.size.toLong(),
                        rallyName = "Neste Rally Finland",
                        stageName = payload.stageName ?: "Ouninpohja",
                        formattedTime = TimeFormatter.formatMillis(payload.timeMillis),
                        isPersonalBest = true,
                        message = "Saved"
                    )
                }
            }
        )

        try {
            server.start(scope)
            val port = server.boundPort
            org.junit.Assert.assertTrue("Server should bind to an ephemeral port", port > 0)

            // 1. GET /health
            val healthConn = java.net.URL("http://127.0.0.1:$port/health").openConnection() as java.net.HttpURLConnection
            healthConn.requestMethod = "GET"
            healthConn.connectTimeout = 2000
            healthConn.readTimeout = 2000
            assertEquals(200, healthConn.responseCode)
            val healthBody = healthConn.inputStream.bufferedReader().readText()
            val healthJson = org.json.JSONObject(healthBody)
            assertEquals("ok", healthJson.getString("status"))
            assertEquals("rally-timer", healthJson.getString("service"))
            healthConn.disconnect()

            // 2. POST /api/v1/stage-time
            val payloadJson = org.json.JSONObject().apply {
                put("stageName", "Ouninpohja")
                put("formattedTime", "06:12.450")
                put("carName", "Toyota Yaris WRC")
                put("dedupeKey", "fin__Ouninpohja__372450")
            }.toString()

            fun postStage(body: String): Pair<Int, String> {
                val conn = java.net.URL("http://127.0.0.1:$port/api/v1/stage-time").openConnection() as java.net.HttpURLConnection
                conn.requestMethod = "POST"
                conn.doOutput = true
                conn.setRequestProperty("Content-Type", "application/json")
                conn.outputStream.use { it.write(body.toByteArray(Charsets.UTF_8)) }
                val code = conn.responseCode
                val stream = if (code >= 400) conn.errorStream else conn.inputStream
                val resp = stream.bufferedReader().readText()
                conn.disconnect()
                return code to resp
            }

            val (code1, resp1) = postStage(payloadJson)
            assertEquals(201, code1)
            assertEquals("saved", org.json.JSONObject(resp1).getString("status"))
            assertEquals("06:12.450", org.json.JSONObject(resp1).getString("formattedTime"))
            assertEquals(1, received.size)
            assertEquals(372450L, received.first().timeMillis)

            // 3. Duplicate POST returns 200 duplicate
            val (code2, resp2) = postStage(payloadJson)
            assertEquals(200, code2)
            assertEquals("duplicate", org.json.JSONObject(resp2).getString("status"))
            assertEquals(1, received.size)

            // 4. Invalid payload returns 400
            val (code3, _) = postStage("""{"stageName":"Ouninpohja"}""")
            assertEquals(400, code3)
        } finally {
            server.stop()
        }
    }

    @Test
    fun `stage run group combines multiple runs from the same stage and orders by fastest time`() {
        val runs = listOf(
            com.example.data.local.StageTimeRecord(
                id = 1L,
                rallyId = "poland",
                rallyName = "ORLEN 74th Rally Poland",
                stageName = "Baranowo",
                stageDistanceKm = 12.4,
                timeMillis = 241_287L,
                weather = "Clear / Sunny",
                camera = "Cockpit / Dash",
                recordedAt = 1000L
            ),
            com.example.data.local.StageTimeRecord(
                id = 2L,
                rallyId = "poland",
                rallyName = "ORLEN 74th Rally Poland",
                stageName = "Baranowo",
                stageDistanceKm = 12.4,
                timeMillis = 215_904L,
                weather = "Clear / Sunny",
                camera = "Cockpit / Dash",
                recordedAt = 2000L
            ),
            com.example.data.local.StageTimeRecord(
                id = 3L,
                rallyId = "poland",
                rallyName = "ORLEN 74th Rally Poland",
                stageName = "Baranowo",
                stageDistanceKm = 12.4,
                timeMillis = 233_784L,
                weather = "Clear / Sunny",
                camera = "Cockpit / Dash",
                recordedAt = 3000L
            ),
            com.example.data.local.StageTimeRecord(
                id = 4L,
                rallyId = "finland",
                rallyName = "Neste Rally Finland",
                stageName = "Ouninpohja",
                stageDistanceKm = 15.3,
                timeMillis = 342_854L,
                weather = "Overcast / Cloudy",
                camera = "Cockpit / Dash",
                recordedAt = 1500L
            )
        )

        val groups = com.example.ui.viewmodel.StageRunGroup.groupRecords(runs)
        assertEquals(2, groups.size)
        // Baranowo has newest run (3000L) so it appears first
        assertEquals("Baranowo", groups[0].stageName)
        assertEquals(3, groups[0].runs.size)
        assertEquals(215_904L, groups[0].bestRecord.timeMillis)
        assertEquals(listOf(215_904L, 233_784L, 241_287L), groups[0].runs.map { it.timeMillis })

        assertEquals("Ouninpohja", groups[1].stageName)
        assertEquals(1, groups[1].runs.size)
    }
}

