package com.vibecoding.prodeskrelay.ui

import android.app.Application
import android.content.Context
import android.net.Uri
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.vibecoding.prodeskrelay.data.RelayApiClient
import com.vibecoding.prodeskrelay.data.RelaySettingsStore
import com.vibecoding.prodeskrelay.model.RelayDevice
import com.vibecoding.prodeskrelay.model.RelayItem
import com.vibecoding.prodeskrelay.model.RelaySettings
import com.vibecoding.prodeskrelay.model.SHARED_DEVICE_NAME
import com.vibecoding.prodeskrelay.service.RelayForegroundService
import kotlinx.coroutines.Job
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch

data class RelayUiState(
    val settings: RelaySettings = RelaySettings(),
    val items: List<RelayItem> = emptyList(),
    val devices: List<RelayDevice> = emptyList(),
    val targetDevice: String = SHARED_DEVICE_NAME,
    val showDone: Boolean = false,
    val online: Boolean = false,
    val loading: Boolean = false,
    val sending: Boolean = false,
    val statusMessage: String? = null,
    val errorMessage: String? = null,
    val loadedSettings: Boolean = false,
    val screenTimeReport: com.vibecoding.prodeskrelay.model.ScreenTimeReport? = null,
    val screenTimeDays: Int = 1,
    val syncingScreenTime: Boolean = false,
)

class RelayViewModel(application: Application) : AndroidViewModel(application) {
    private val store = RelaySettingsStore(application)
    private val api = RelayApiClient()

    private val _state = MutableStateFlow(RelayUiState())
    val state: StateFlow<RelayUiState> = _state.asStateFlow()

    private var refreshJob: Job? = null

    init {
        viewModelScope.launch {
            store.settingsFlow.collect { s ->
                val wasLoaded = _state.value.loadedSettings
                _state.update {
                    it.copy(
                        settings = s,
                        targetDevice = if (!wasLoaded) s.defaultTarget else it.targetDevice,
                        loadedSettings = true,
                    )
                }
                if (!wasLoaded) {
                    syncServiceState(s.serviceEnabled)
                    refresh(silent = false)
                }
            }
        }
        startForegroundPolling()
    }

    private fun startForegroundPolling() {
        refreshJob?.cancel()
        refreshJob = viewModelScope.launch {
            while (isActive) {
                delay(15_000L)
                if (_state.value.loadedSettings) {
                    refresh(silent = true)
                }
            }
        }
    }

    private fun syncServiceState(enabled: Boolean) {
        val ctx = getApplication<Application>()
        try {
            if (enabled) {
                RelayForegroundService.start(ctx)
            } else {
                RelayForegroundService.stop(ctx)
            }
        } catch (_: Exception) {
            // Android 12+ background start restrictions if invoked off-screen
        }
    }

    fun setTargetDevice(target: String) {
        _state.update { it.copy(targetDevice = target) }
    }

    fun setShowDone(showDone: Boolean) {
        _state.update { it.copy(showDone = showDone) }
        refresh(silent = true)
    }

    fun clearBanner() {
        _state.update { it.copy(statusMessage = null, errorMessage = null) }
    }

    fun refresh(silent: Boolean = false, refreshDevices: Boolean = false) {
        viewModelScope.launch {
            val st = _state.value
            if (!silent) _state.update { it.copy(loading = true, errorMessage = null) }
            try {
                val items = api.listItems(
                    settings = st.settings,
                    target = st.settings.deviceName,
                    includeDone = st.showDone,
                    includeShared = st.settings.includeShared,
                )
                val devices = api.listDevices(st.settings, refresh = refreshDevices)
                _state.update {
                    it.copy(
                        items = items,
                        devices = devices,
                        online = true,
                        loading = false,
                        errorMessage = if (silent) it.errorMessage else null,
                    )
                }
            } catch (e: Exception) {
                _state.update {
                    it.copy(
                        online = false,
                        loading = false,
                        errorMessage = if (silent) it.errorMessage else (e.message ?: "Cannot reach server"),
                    )
                }
            }
        }
    }

    fun sendText(content: String, target: String, pinned: Boolean = false, onSuccess: () -> Unit = {}) {
        val trimmed = content.trim()
        if (trimmed.isEmpty()) return
        viewModelScope.launch {
            val st = _state.value
            _state.update { it.copy(sending = true, errorMessage = null) }
            try {
                api.sendText(st.settings, target, trimmed, pinned = pinned)
                _state.update { it.copy(sending = false, statusMessage = "Sent to $target", online = true) }
                onSuccess()
                refresh(silent = true)
            } catch (e: Exception) {
                _state.update { it.copy(sending = false, errorMessage = e.message ?: "Send failed") }
            }
        }
    }

    fun sendFile(context: Context, uri: Uri, target: String, note: String = "") {
        viewModelScope.launch {
            val st = _state.value
            _state.update { it.copy(sending = true, errorMessage = null) }
            try {
                val item = api.sendFileFromUri(context, st.settings, target, uri, note = note)
                _state.update {
                    it.copy(
                        sending = false,
                        statusMessage = "Sent ${item.fileName} to $target",
                        online = true,
                    )
                }
                refresh(silent = true)
            } catch (e: Exception) {
                _state.update { it.copy(sending = false, errorMessage = e.message ?: "Upload failed") }
            }
        }
    }

    fun toggleDone(item: RelayItem) {
        viewModelScope.launch {
            val st = _state.value
            try {
                api.markDone(st.settings, item.id, !item.done)
                refresh(silent = true)
            } catch (e: Exception) {
                _state.update { it.copy(errorMessage = e.message ?: "Failed to update item") }
            }
        }
    }

    fun togglePin(item: RelayItem) {
        viewModelScope.launch {
            val st = _state.value
            try {
                api.setPinned(st.settings, item.id, !item.pinned)
                refresh(silent = true)
            } catch (e: Exception) {
                _state.update { it.copy(errorMessage = e.message ?: "Failed to update pin") }
            }
        }
    }

    fun deleteItem(item: RelayItem) {
        viewModelScope.launch {
            val st = _state.value
            try {
                api.deleteItem(st.settings, item.id)
                _state.update { it.copy(items = it.items.filterNot { x -> x.id == item.id }, statusMessage = "Deleted") }
            } catch (e: Exception) {
                _state.update { it.copy(errorMessage = e.message ?: "Delete failed") }
            }
        }
    }

    fun sendToYtDlp(item: RelayItem) {
        viewModelScope.launch {
            val st = _state.value
            try {
                val msg = api.sendToYtDlp(st.settings, item.id)
                _state.update { it.copy(statusMessage = msg) }
            } catch (e: Exception) {
                _state.update { it.copy(errorMessage = e.message ?: "YT-Downloader failed") }
            }
        }
    }

    fun saveFile(context: Context, item: RelayItem) {
        viewModelScope.launch {
            val st = _state.value
            try {
                val path = api.downloadFileToDownloads(context, st.settings, item.id, item.fileName, item.fileMime)
                _state.update { it.copy(statusMessage = "Saved to $path") }
            } catch (e: Exception) {
                _state.update { it.copy(errorMessage = e.message ?: "Download failed") }
            }
        }
    }

    fun wakeDevice(device: RelayDevice) {
        viewModelScope.launch {
            val st = _state.value
            try {
                val msg = api.wakeDevice(st.settings, device.id)
                _state.update { it.copy(statusMessage = msg) }
            } catch (e: Exception) {
                _state.update { it.copy(errorMessage = e.message ?: "Wake failed") }
            }
        }
    }

    fun saveSettings(updated: RelaySettings) {
        viewModelScope.launch {
            store.updateSettings(updated)
            val ctx = getApplication<Application>()
            try {
                if (updated.serviceEnabled) {
                    RelayForegroundService.reconnect(ctx)
                } else {
                    RelayForegroundService.stop(ctx)
                }
            } catch (_: Exception) {
            }
            _state.update {
                it.copy(
                    settings = updated,
                    targetDevice = updated.defaultTarget,
                    statusMessage = "Settings saved",
                )
            }
            refresh(silent = false)
        }
    }

    fun loadScreenTime(days: Int = _state.value.screenTimeDays) {
        _state.update { it.copy(screenTimeDays = days) }
        viewModelScope.launch {
            val st = _state.value
            try {
                val report = api.getScreenTime(st.settings, days = days)
                _state.update { it.copy(screenTimeReport = report, online = true) }
            } catch (e: Exception) {
                _state.update { it.copy(errorMessage = e.message ?: "Failed to load Screen Time") }
            }
        }
    }

    fun syncScreenTimeNow(force: Boolean = true) {
        if (_state.value.syncingScreenTime) return
        viewModelScope.launch {
            val st = _state.value
            _state.update { it.copy(syncingScreenTime = true, errorMessage = null) }
            try {
                val res = com.vibecoding.prodeskrelay.screentime.ScreenTimeSyncHelper.syncOnce(
                    context = getApplication<Application>(),
                    settings = st.settings,
                    store = store,
                    api = api,
                    lookbackDays = 7,
                    force = force,
                )
                _state.update {
                    it.copy(
                        syncingScreenTime = false,
                        statusMessage = res.message,
                        errorMessage = if (!res.synced && res.message.contains("permission", ignoreCase = true)) res.message else null,
                    )
                }
                if (res.synced) loadScreenTime(st.screenTimeDays)
            } catch (e: Exception) {
                _state.update {
                    it.copy(
                        syncingScreenTime = false,
                        errorMessage = e.message ?: "Screen Time sync failed",
                    )
                }
            }
        }
    }
}
