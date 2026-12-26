package com.example.ui.viewmodel

import android.app.Application
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.example.BuildConfig
import com.example.data.local.StageTimeRecord
import com.example.data.local.WrcDatabase
import com.example.data.model.Rally
import com.example.data.model.RallyPresets
import com.example.data.model.StagePreset
import com.example.data.model.TimeFormatter
import com.example.data.preferences.SessionPreferences
import com.example.data.preferences.StageSessionConfig
import com.example.data.preferences.ThemeConfig
import com.example.data.preferences.ThemePreferences
import com.example.data.repository.WrcRepository
import com.example.data.sync.LanSyncServer
import com.example.data.sync.NetworkAddressHelper
import com.example.data.sync.StagePresetMatcher
import com.example.data.sync.StageTimePayload
import com.example.data.sync.SyncHandleResult
import com.example.ui.theme.AppThemeMode
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.combine
import kotlinx.coroutines.flow.distinctUntilChanged
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.flow.flowOn
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import kotlinx.coroutines.withContext
import org.json.JSONArray
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone

data class RallyFilterState(
    val selectedRallyId: String? = null,
    val selectedWeather: String? = null,
    val selectedCamera: String? = null,
    val searchQuery: String = "",
    val personalBestsOnly: Boolean = false,
    val favoritesOnly: Boolean = false
)

data class PcSyncState(
    val isEnabled: Boolean = true,
    val isRunning: Boolean = false,
    val isPcConnected: Boolean = false,
    val connectedPeerIp: String? = null,
    val lastPeerSeenAt: Long? = null,
    val port: Int = LanSyncServer.DEFAULT_HTTP_PORT,
    val discoveryPort: Int = LanSyncServer.DEFAULT_DISCOVERY_PORT,
    val localIps: List<String> = emptyList(),
    val receivedCount: Int = 0,
    val lastSyncedSummary: String? = null,
    val lastSyncedAt: Long? = null,
    val lastError: String? = null
)

data class StageRunGroup(
    val stageKey: String,
    val rallyId: String,
    val rallyName: String,
    val stageName: String,
    val stageDistanceKm: Double,
    val bestRecord: StageTimeRecord,
    val latestRecordedAt: Long,
    val runs: List<StageTimeRecord>
) {
    companion object {
        fun groupRecords(records: List<StageTimeRecord>): List<StageRunGroup> {
            return records
                .groupBy { "${it.rallyId}__${it.stageName}" }
                .map { (key, stageRuns) ->
                    val sortedFastest = stageRuns.sortedWith(
                        compareBy<StageTimeRecord> { it.timeMillis }
                            .thenByDescending { it.recordedAt }
                    )
                    val best = sortedFastest.first()
                    val latestAt = stageRuns.maxOf { it.recordedAt }
                    StageRunGroup(
                        stageKey = key,
                        rallyId = best.rallyId,
                        rallyName = best.rallyName,
                        stageName = best.stageName,
                        stageDistanceKm = best.stageDistanceKm,
                        bestRecord = best,
                        latestRecordedAt = latestAt,
                        runs = sortedFastest
                    )
                }
                .sortedByDescending { it.latestRecordedAt }
        }
    }
}

class WrcViewModel(application: Application) : AndroidViewModel(application) {
    private val database = WrcDatabase.getDatabase(application)
    private val repository = WrcRepository(database.stageTimeDao())
    private val themePreferences = ThemePreferences(application)
    private val sessionPreferences = SessionPreferences(application)

    val themeConfig: StateFlow<ThemeConfig> = themePreferences.themeConfigFlow
        .stateIn(
            scope = viewModelScope,
            started = SharingStarted.WhileSubscribed(5000),
            initialValue = ThemeConfig()
        )

    val activeSession: StateFlow<StageSessionConfig> = sessionPreferences.sessionFlow
        .stateIn(
            scope = viewModelScope,
            started = SharingStarted.Eagerly,
            initialValue = StageSessionConfig()
        )

    val allRecords: StateFlow<List<StageTimeRecord>> = repository.allRecords
        .stateIn(
            scope = viewModelScope,
            started = SharingStarted.WhileSubscribed(5000),
            initialValue = emptyList()
        )

    private val _filterState = MutableStateFlow(RallyFilterState())
    val filterState: StateFlow<RallyFilterState> = _filterState.asStateFlow()

    // UI Sheets State
    private val _isRecordSheetOpen = MutableStateFlow(false)
    val isRecordSheetOpen: StateFlow<Boolean> = _isRecordSheetOpen.asStateFlow()

    private val _editingRecord = MutableStateFlow<StageTimeRecord?>(null)
    val editingRecord: StateFlow<StageTimeRecord?> = _editingRecord.asStateFlow()

    private val _prefillTimeMillis = MutableStateFlow<Long?>(null)
    val prefillTimeMillis: StateFlow<Long?> = _prefillTimeMillis.asStateFlow()

    private val _pendingSheetSession = MutableStateFlow<StageSessionConfig?>(null)
    val pendingSheetSession: StateFlow<StageSessionConfig?> = _pendingSheetSession.asStateFlow()

    private val _isThemeSheetOpen = MutableStateFlow(false)
    val isThemeSheetOpen: StateFlow<Boolean> = _isThemeSheetOpen.asStateFlow()

    private val _isExportImportSheetOpen = MutableStateFlow(false)
    val isExportImportSheetOpen: StateFlow<Boolean> = _isExportImportSheetOpen.asStateFlow()

    private val _isPcSyncSheetOpen = MutableStateFlow(false)
    val isPcSyncSheetOpen: StateFlow<Boolean> = _isPcSyncSheetOpen.asStateFlow()

    private val _leaderboardTarget = MutableStateFlow<Pair<Rally, StagePreset>?>(null)
    val leaderboardTarget: StateFlow<Pair<Rally, StagePreset>?> = _leaderboardTarget.asStateFlow()

    private val _toastMessage = MutableStateFlow<String?>(null)
    val toastMessage: StateFlow<String?> = _toastMessage.asStateFlow()

    private val _pcSyncState = MutableStateFlow(
        PcSyncState(localIps = NetworkAddressHelper.getLocalIpv4Addresses())
    )
    val pcSyncState: StateFlow<PcSyncState> = _pcSyncState.asStateFlow()

    private val syncDedupeMutex = Mutex()
    private val recentSyncKeys = LinkedHashMap<String, Long>()

    private val lanSyncServer = LanSyncServer(
        appVersion = BuildConfig.VERSION_NAME,
        healthInfoProvider = {
            val session = activeSession.value
            JSONObject().apply {
                put("recordCount", allRecords.value.size)
                put(
                    "activeSession",
                    JSONObject().apply {
                        put("rallyId", session.rallyId)
                        put("rallyName", session.rallyName)
                        put("stageName", session.stageName)
                        put("carName", session.carName)
                        put("carClass", session.carClass)
                        put("weather", session.weather)
                        put("camera", session.camera)
                        put("transmission", session.transmission)
                    }
                )
            }
        },
        recordsJsonProvider = { exportRecordsToJson() },
        onStageTimeReceived = { payload -> handleIncomingPcStageTime(payload) },
        onServerStateChanged = { running, boundPort, error ->
            _pcSyncState.update {
                it.copy(
                    isRunning = running,
                    isPcConnected = if (running) it.isPcConnected else false,
                    connectedPeerIp = if (running) it.connectedPeerIp else null,
                    port = boundPort,
                    localIps = NetworkAddressHelper.getLocalIpv4Addresses(),
                    lastError = error
                )
            }
        },
        onPeerActivity = { peerIp ->
            val now = System.currentTimeMillis()
            _pcSyncState.update {
                it.copy(
                    isPcConnected = true,
                    connectedPeerIp = peerIp,
                    lastPeerSeenAt = now,
                    lastError = null
                )
            }
        }
    )

    init {
        viewModelScope.launch {
            sessionPreferences.sessionFlow
                .map { it.pcSyncEnabled }
                .distinctUntilChanged()
                .collect { enabled ->
                    _pcSyncState.update {
                        it.copy(
                            isEnabled = enabled,
                            localIps = NetworkAddressHelper.getLocalIpv4Addresses()
                        )
                    }
                    if (enabled) {
                        lanSyncServer.start(viewModelScope)
                    } else {
                        lanSyncServer.stop()
                    }
                }
        }

        // Automatically mark PC disconnected if no heartbeat arrives within 25 seconds
        viewModelScope.launch(Dispatchers.Default) {
            while (isActive) {
                delay(5_000L)
                val state = _pcSyncState.value
                val lastSeen = state.lastPeerSeenAt
                if (state.isPcConnected && (lastSeen == null || System.currentTimeMillis() - lastSeen > PC_PEER_TIMEOUT_MS)) {
                    _pcSyncState.update {
                        it.copy(isPcConnected = false, connectedPeerIp = null)
                    }
                }
            }
        }
    }

    // Derived filtered records flow
    val filteredRecords: StateFlow<List<StageTimeRecord>> = combine(
        allRecords,
        filterState
    ) { records, filters ->
        var list = records

        if (filters.selectedRallyId != null) {
            list = list.filter { it.rallyId == filters.selectedRallyId }
        }
        if (filters.selectedWeather != null) {
            list = list.filter { it.weather.contains(filters.selectedWeather, ignoreCase = true) }
        }
        if (filters.selectedCamera != null) {
            list = list.filter { it.camera.contains(filters.selectedCamera, ignoreCase = true) }
        }
        if (filters.favoritesOnly) {
            list = list.filter { it.isFavorite }
        }
        if (filters.searchQuery.isNotBlank()) {
            val q = filters.searchQuery.trim().lowercase()
            list = list.filter {
                it.stageName.lowercase().contains(q) ||
                        it.rallyName.lowercase().contains(q) ||
                        it.carName.lowercase().contains(q) ||
                        it.notes.lowercase().contains(q)
            }
        }
        if (filters.personalBestsOnly) {
            val pbs = list.groupBy { "${it.rallyId}__${it.stageName}" }
                .mapValues { entry -> entry.value.minByOrNull { it.timeMillis } }
                .values.filterNotNull()
                .sortedByDescending { it.recordedAt }
            list = pbs
        }
        list
    }.flowOn(Dispatchers.Default).stateIn(
        scope = viewModelScope,
        started = SharingStarted.WhileSubscribed(5000),
        initialValue = emptyList()
    )

    // Always combine all runs belonging to the same stage into one card
    val groupedStageRuns: StateFlow<List<StageRunGroup>> = filteredRecords
        .map { records -> StageRunGroup.groupRecords(records) }
        .flowOn(Dispatchers.Default)
        .stateIn(
            scope = viewModelScope,
            started = SharingStarted.WhileSubscribed(5000),
            initialValue = emptyList()
        )

    // Best times by stage across all records (kept active eagerly so background PC sync never sees emptyMap)
    val bestTimesMap: StateFlow<Map<String, Long>> = allRecords.map { records ->
        records.groupBy { "${it.rallyId}__${it.stageName}" }
            .mapValues { entry -> entry.value.minOfOrNull { it.timeMillis } ?: 0L }
    }.flowOn(Dispatchers.Default).stateIn(
        scope = viewModelScope,
        started = SharingStarted.Eagerly,
        initialValue = emptyMap()
    )

    fun showToast(msg: String) {
        _toastMessage.value = msg
    }

    fun clearToast() {
        _toastMessage.value = null
    }

    // Filter controls
    fun setRallyFilter(rallyId: String?) {
        _filterState.update { it.copy(selectedRallyId = rallyId) }
    }

    fun setWeatherFilter(weather: String?) {
        _filterState.update { it.copy(selectedWeather = weather) }
    }

    fun setCameraFilter(camera: String?) {
        _filterState.update { it.copy(selectedCamera = camera) }
    }

    fun setSearchQuery(query: String) {
        _filterState.update { it.copy(searchQuery = query) }
    }

    fun togglePersonalBestsOnly() {
        _filterState.update { it.copy(personalBestsOnly = !it.personalBestsOnly) }
    }

    fun toggleFavoritesOnly() {
        _filterState.update { it.copy(favoritesOnly = !it.favoritesOnly) }
    }

    fun clearAllFilters() {
        _filterState.value = RallyFilterState()
    }

    // Active Stage Session controls
    fun updateActiveSession(config: StageSessionConfig) {
        viewModelScope.launch {
            sessionPreferences.saveSession(config)
        }
    }

    fun setSessionRally(rallyId: String) {
        val rally = RallyPresets.RALLIES.firstOrNull { it.id == rallyId } ?: return
        val stage = rally.stages.first()
        val current = activeSession.value
        val updated = current.copy(
            rallyId = rally.id,
            rallyName = rally.name,
            stageName = stage.name,
            stageDistanceKm = stage.distanceKm
        )
        updateActiveSession(updated)
    }

    fun setSessionStage(stageName: String) {
        val rally = RallyPresets.RALLIES.firstOrNull { it.id == activeSession.value.rallyId }
            ?: RallyPresets.RALLIES.first()
        val stage = rally.stages.firstOrNull { it.name == stageName } ?: return
        val current = activeSession.value
        val updated = current.copy(
            stageName = stage.name,
            stageDistanceKm = stage.distanceKm
        )
        updateActiveSession(updated)
    }

    fun advanceToNextStage() {
        val rally = RallyPresets.RALLIES.firstOrNull { it.id == activeSession.value.rallyId }
            ?: RallyPresets.RALLIES.first()
        val currentIndex = rally.stages.indexOfFirst { it.name == activeSession.value.stageName }
        val nextIndex = if (currentIndex != -1 && currentIndex + 1 < rally.stages.size) {
            currentIndex + 1
        } else {
            0
        }
        val nextStage = rally.stages[nextIndex]
        updateActiveSession(
            activeSession.value.copy(
                stageName = nextStage.name,
                stageDistanceKm = nextStage.distanceKm
            )
        )
        showToast("Stage: ${nextStage.name}")
    }

    fun advanceToPreviousStage() {
        val rally = RallyPresets.RALLIES.firstOrNull { it.id == activeSession.value.rallyId }
            ?: RallyPresets.RALLIES.first()
        val currentIndex = rally.stages.indexOfFirst { it.name == activeSession.value.stageName }
        val prevIndex = if (currentIndex > 0) {
            currentIndex - 1
        } else {
            rally.stages.size - 1
        }
        val prevStage = rally.stages[prevIndex]
        updateActiveSession(
            activeSession.value.copy(
                stageName = prevStage.name,
                stageDistanceKm = prevStage.distanceKm
            )
        )
        showToast("Stage: ${prevStage.name}")
    }

    fun setSessionWeather(weather: String) {
        updateActiveSession(activeSession.value.copy(weather = weather))
    }

    fun setSessionCamera(camera: String) {
        updateActiveSession(activeSession.value.copy(camera = camera))
    }

    fun setSessionCar(carName: String, carClass: String = activeSession.value.carClass) {
        updateActiveSession(activeSession.value.copy(carName = carName, carClass = carClass))
    }

    fun setSessionTransmission(trans: String) {
        updateActiveSession(activeSession.value.copy(transmission = trans))
    }

    fun toggleStickySession(enabled: Boolean) {
        viewModelScope.launch {
            sessionPreferences.setStickyEnabled(enabled)
            showToast(if (enabled) "Sticky Stage Settings ON" else "Sticky Stage Settings OFF")
        }
    }

    fun repeatStageRun(record: StageTimeRecord) {
        val config = activeSession.value.copy(
            rallyId = record.rallyId,
            rallyName = record.rallyName,
            stageName = record.stageName,
            stageDistanceKm = record.stageDistanceKm,
            weather = record.weather,
            camera = record.camera,
            carName = record.carName,
            carClass = record.carClass,
            transmission = record.transmission,
            notes = record.notes
        )
        openNewRecordSheet(stageConfig = config)
    }

    fun openLeaderboardStageRecord(rally: Rally, stage: StagePreset) {
        val current = activeSession.value
        val config = current.copy(
            rallyId = rally.id,
            rallyName = rally.name,
            stageName = stage.name,
            stageDistanceKm = stage.distanceKm
        )
        openNewRecordSheet(stageConfig = config)
    }

    // Recording Sheet controls (Manual time entry)
    fun openNewRecordSheet(prefillMillis: Long? = null, stageConfig: StageSessionConfig? = null) {
        _editingRecord.value = null
        _prefillTimeMillis.value = prefillMillis
        _pendingSheetSession.value = stageConfig
        if (stageConfig != null) {
            updateActiveSession(stageConfig)
        }
        _isRecordSheetOpen.value = true
    }

    fun openEditRecordSheet(record: StageTimeRecord) {
        _editingRecord.value = record
        _prefillTimeMillis.value = record.timeMillis
        _pendingSheetSession.value = null
        _isRecordSheetOpen.value = true
    }

    fun closeRecordSheet() {
        _isRecordSheetOpen.value = false
        _editingRecord.value = null
        _prefillTimeMillis.value = null
        _pendingSheetSession.value = null
    }

    fun saveOrUpdateRecord(
        rallyId: String,
        rallyName: String,
        stageName: String,
        distanceKm: Double,
        timeMillis: Long,
        weather: String,
        camera: String,
        carName: String,
        carClass: String,
        transmission: String,
        notes: String
    ) {
        viewModelScope.launch {
            val currentEdit = _editingRecord.value
            if (currentEdit != null) {
                val updated = currentEdit.copy(
                    rallyId = rallyId,
                    rallyName = rallyName,
                    stageName = stageName,
                    stageDistanceKm = distanceKm,
                    timeMillis = timeMillis,
                    weather = weather,
                    camera = camera,
                    carName = carName,
                    carClass = carClass,
                    transmission = transmission,
                    notes = notes
                )
                repository.updateRecord(updated)
                showToast("Stage record updated")
            } else {
                val newRecord = StageTimeRecord(
                    rallyId = rallyId,
                    rallyName = rallyName,
                    stageName = stageName,
                    stageDistanceKm = distanceKm,
                    timeMillis = timeMillis,
                    weather = weather,
                    camera = camera,
                    carName = carName,
                    carClass = carClass,
                    transmission = transmission,
                    notes = notes,
                    recordedAt = System.currentTimeMillis()
                )
                repository.insertRecord(newRecord)
                showToast("Logged stage time: ${TimeFormatter.formatMillis(timeMillis)}")
            }

            // Keep settings locked and remembered for subsequent runs
            if (activeSession.value.stickyEnabled) {
                sessionPreferences.saveSession(
                    activeSession.value.copy(
                        rallyId = rallyId,
                        rallyName = rallyName,
                        stageName = stageName,
                        stageDistanceKm = distanceKm,
                        weather = weather,
                        camera = camera,
                        carName = carName,
                        carClass = carClass,
                        transmission = transmission,
                        notes = notes
                    )
                )
            }
            closeRecordSheet()
        }
    }

    fun toggleFavorite(record: StageTimeRecord) {
        viewModelScope.launch {
            repository.updateRecord(record.copy(isFavorite = !record.isFavorite))
        }
    }

    fun deleteRecord(record: StageTimeRecord) {
        viewModelScope.launch {
            repository.deleteRecord(record)
            showToast("Record deleted")
        }
    }

    fun clearAllData() {
        viewModelScope.launch {
            repository.clearAll()
            showToast("All stage records cleared")
        }
    }

    // Leaderboard
    fun openLeaderboard(rally: Rally, stage: StagePreset) {
        _leaderboardTarget.value = rally to stage
    }

    fun closeLeaderboard() {
        _leaderboardTarget.value = null
    }

    // Theme controls
    fun openThemeSheet() {
        _isThemeSheetOpen.value = true
    }

    fun closeThemeSheet() {
        _isThemeSheetOpen.value = false
    }

    fun setThemeMode(mode: AppThemeMode) {
        viewModelScope.launch {
            themePreferences.setThemeMode(mode)
        }
    }

    fun toggleAmoled() {
        val current = themeConfig.value.themeMode
        val next = if (current == AppThemeMode.AMOLED) AppThemeMode.DARK else AppThemeMode.AMOLED
        setThemeMode(next)
    }

    fun setDynamicColor(enabled: Boolean) {
        viewModelScope.launch {
            themePreferences.setDynamicColor(enabled)
        }
    }

    // Export / Import
    fun openExportImportSheet() {
        _isExportImportSheetOpen.value = true
    }

    fun closeExportImportSheet() {
        _isExportImportSheetOpen.value = false
    }

    fun exportRecordsToJson(): String {
        val records = allRecords.value
        val array = JSONArray()
        for (r in records) {
            val obj = JSONObject().apply {
                put("id", r.id)
                put("rallyId", r.rallyId)
                put("rallyName", r.rallyName)
                put("stageName", r.stageName)
                put("stageDistanceKm", r.stageDistanceKm)
                put("timeMillis", r.timeMillis)
                put("weather", r.weather)
                put("camera", r.camera)
                put("carName", r.carName)
                put("carClass", r.carClass)
                put("transmission", r.transmission)
                put("notes", r.notes)
                put("recordedAt", r.recordedAt)
                put("isFavorite", r.isFavorite)
            }
            array.put(obj)
        }
        return array.toString(2)
    }

    fun exportRecordsToCsv(): String {
        val sb = StringBuilder()
        sb.append("Rally,Stage,Distance_km,Time,Time_ms,Weather,Camera,Car,Class,Transmission,Date,Notes\n")
        for (r in allRecords.value) {
            sb.append(
                listOf(
                    csvEscape(r.rallyName),
                    csvEscape(r.stageName),
                    r.stageDistanceKm.toString(),
                    csvEscape(TimeFormatter.formatMillis(r.timeMillis)),
                    r.timeMillis.toString(),
                    csvEscape(r.weather),
                    csvEscape(r.camera),
                    csvEscape(r.carName),
                    csvEscape(r.carClass),
                    csvEscape(r.transmission),
                    csvEscape(formatIsoUtc(r.recordedAt)),
                    csvEscape(r.notes)
                ).joinToString(",")
            ).append('\n')
        }
        return sb.toString()
    }

    fun importRecordsFromJson(jsonStr: String, onResult: (Boolean, String) -> Unit = { _, _ -> }) {
        viewModelScope.launch {
            val outcome = withContext(Dispatchers.IO) {
                try {
                    val array = JSONArray(jsonStr)
                    val list = mutableListOf<StageTimeRecord>()
                    for (i in 0 until array.length()) {
                        val obj = array.optJSONObject(i) ?: continue
                        val rallyId = obj.optString("rallyId", "").trim()
                        val stageName = obj.optString("stageName", "").trim()
                        val timeMillis = obj.optLong("timeMillis", -1L)
                        val stageDistanceKm = if (obj.has("stageDistanceKm") && !obj.isNull("stageDistanceKm")) {
                            obj.optDouble("stageDistanceKm", Double.NaN)
                        } else {
                            5.0
                        }
                        if (timeMillis <= 0L ||
                            rallyId.isBlank() ||
                            stageName.isBlank() ||
                            !stageDistanceKm.isFinite() ||
                            stageDistanceKm < 0.0
                        ) {
                            continue
                        }
                        val rallyName = obj.optString("rallyName", "").trim().ifBlank {
                            RallyPresets.RALLIES.firstOrNull { it.id == rallyId }?.name ?: rallyId
                        }
                        list.add(
                            StageTimeRecord(
                                rallyId = rallyId,
                                rallyName = rallyName,
                                stageName = stageName,
                                stageDistanceKm = stageDistanceKm,
                                timeMillis = timeMillis,
                                weather = obj.optString("weather", "Clear / Sunny"),
                                camera = obj.optString("camera", "Cockpit / Dash"),
                                carName = obj.optString("carName", "Rally Spec 4WD"),
                                carClass = obj.optString("carClass", "Class 1"),
                                transmission = obj.optString("transmission", "Sequential"),
                                notes = obj.optString("notes", ""),
                                recordedAt = obj.optLong("recordedAt", System.currentTimeMillis()),
                                isFavorite = obj.optBoolean("isFavorite", false)
                            )
                        )
                    }
                    if (list.isNotEmpty()) {
                        repository.insertAll(list)
                        Pair(true, "Successfully imported ${list.size} stage records.")
                    } else {
                        Pair(false, "No valid records found in JSON.")
                    }
                } catch (e: Exception) {
                    Pair(false, "Import failed: ${e.message}")
                }
            }
            onResult(outcome.first, outcome.second)
        }
    }

    // PC Auto-Sync controls
    fun openPcSyncSheet() {
        refreshSyncAddresses()
        _isPcSyncSheetOpen.value = true
    }

    fun closePcSyncSheet() {
        _isPcSyncSheetOpen.value = false
    }

    fun refreshSyncAddresses() {
        _pcSyncState.update {
            it.copy(localIps = NetworkAddressHelper.getLocalIpv4Addresses())
        }
    }

    fun togglePcSync(enabled: Boolean) {
        viewModelScope.launch {
            sessionPreferences.setPcSyncEnabled(enabled)
            showToast(if (enabled) "PC Auto-Sync listening on LAN" else "PC Auto-Sync paused")
        }
    }

    suspend fun handleIncomingPcStageTime(payload: StageTimePayload): SyncHandleResult {
        if (payload.timeMillis <= 0L) {
            return SyncHandleResult(status = "error", message = "Invalid stage time")
        }

        val session = sessionPreferences.sessionFlow.first()
        val matched = StagePresetMatcher.matchStage(
            rallyId = payload.rallyId,
            rallyName = payload.rallyName,
            stageName = payload.stageName
        )

        val resolvedRallyId = matched?.first?.id ?: payload.rallyId ?: session.rallyId
        val resolvedRallyName = matched?.first?.name ?: payload.rallyName ?: session.rallyName
        val resolvedStageName = matched?.second?.name ?: payload.stageName ?: session.stageName
        val resolvedDistanceKm = matched?.second?.distanceKm
            ?: payload.stageDistanceKm
            ?: session.stageDistanceKm
        val resolvedWeather = payload.weather ?: session.weather
        val resolvedCamera = payload.camera ?: session.camera
        val resolvedCarName = payload.carName ?: session.carName
        val resolvedCarClass = StagePresetMatcher.resolveCarClass(resolvedCarName, payload.carClass)
            ?: session.carClass
        val resolvedTransmission = payload.transmission ?: session.transmission
        val resolvedNotes = payload.notes ?: "Auto-synced from PC"

        val formattedTime = TimeFormatter.formatMillis(payload.timeMillis)
        val dedupeKey = payload.dedupeKey ?: "${resolvedRallyId}__${resolvedStageName}__${payload.timeMillis}"
        val now = System.currentTimeMillis()

        val isDuplicate = syncDedupeMutex.withLock {
            val cutoff = now - SYNC_DEDUPE_WINDOW_MS
            recentSyncKeys.entries.removeAll { it.value < cutoff }
            val previous = recentSyncKeys[dedupeKey]
            if (previous != null && (now - previous) < SYNC_DEDUPE_WINDOW_MS) {
                true
            } else {
                recentSyncKeys[dedupeKey] = now
                false
            }
        }

        if (isDuplicate) {
            return SyncHandleResult(
                status = "duplicate",
                rallyName = resolvedRallyName,
                stageName = resolvedStageName,
                formattedTime = formattedTime,
                message = "Duplicate run ignored"
            )
        }

        val existingBest = repository.getBestTimeForStage(resolvedRallyId, resolvedStageName)
        val isPb = existingBest == null || payload.timeMillis < existingBest

        val record = StageTimeRecord(
            rallyId = resolvedRallyId,
            rallyName = resolvedRallyName,
            stageName = resolvedStageName,
            stageDistanceKm = resolvedDistanceKm,
            timeMillis = payload.timeMillis,
            weather = resolvedWeather,
            camera = resolvedCamera,
            carName = resolvedCarName,
            carClass = resolvedCarClass,
            transmission = resolvedTransmission,
            notes = resolvedNotes,
            recordedAt = now
        )
        val insertedId = repository.insertRecord(record)

        if (session.stickyEnabled) {
            sessionPreferences.saveSession(
                session.copy(
                    rallyId = resolvedRallyId,
                    rallyName = resolvedRallyName,
                    stageName = resolvedStageName,
                    stageDistanceKm = resolvedDistanceKm,
                    weather = resolvedWeather,
                    camera = resolvedCamera,
                    carName = resolvedCarName,
                    carClass = resolvedCarClass,
                    transmission = resolvedTransmission
                )
            )
        }

        val summary = "$resolvedStageName • $formattedTime"
        _pcSyncState.update {
            it.copy(
                receivedCount = it.receivedCount + 1,
                lastSyncedSummary = summary,
                lastSyncedAt = now,
                lastError = null
            )
        }
        showToast(if (isPb) "PC Sync • PB! $summary" else "PC Sync: $summary")

        return SyncHandleResult(
            status = "saved",
            recordId = insertedId,
            rallyName = resolvedRallyName,
            stageName = resolvedStageName,
            formattedTime = formattedTime,
            isPersonalBest = isPb,
            message = "Logged $summary"
        )
    }

    override fun onCleared() {
        lanSyncServer.stop()
        super.onCleared()
    }

    companion object {
        private const val SYNC_DEDUPE_WINDOW_MS = 90_000L
        private const val PC_PEER_TIMEOUT_MS = 25_000L

        fun csvEscape(value: String): String {
            val normalized = value.replace("\r\n", " ").replace("\n", " ").replace("\r", " ")
            return "\"${normalized.replace("\"", "\"\"")}\""
        }

        fun formatIsoUtc(epochMillis: Long): String {
            val fmt = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'", Locale.US)
            fmt.timeZone = TimeZone.getTimeZone("UTC")
            return fmt.format(Date(epochMillis))
        }
    }
}
