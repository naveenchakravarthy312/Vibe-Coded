package com.vibecoding.vibestore.ui

import android.app.Application
import android.content.Intent
import android.content.pm.PackageInstaller
import android.content.pm.PackageManager
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.vibecoding.vibestore.data.AppTaskState
import com.vibecoding.vibestore.data.CatalogEntry
import com.vibecoding.vibestore.data.CatalogRepository
import com.vibecoding.vibestore.data.InstallBadgeState
import com.vibecoding.vibestore.data.SettingsStore
import com.vibecoding.vibestore.data.ShizukuStatus
import com.vibecoding.vibestore.data.StoreAppItem
import com.vibecoding.vibestore.data.StoreSettings
import com.vibecoding.vibestore.install.ApkInstaller
import com.vibecoding.vibestore.install.InstallEventBus
import com.vibecoding.vibestore.ui.theme.AppThemeMode
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asSharedFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import rikka.shizuku.Shizuku

data class StoreUiState(
    val isSyncing: Boolean = false,
    val fromCache: Boolean = false,
    val statusText: String = "Syncing catalog…",
    val searchQuery: String = "",
    val items: List<StoreAppItem> = emptyList(),
    val settings: StoreSettings = StoreSettings(),
    val shizukuStatus: ShizukuStatus = ShizukuStatus.NOT_RUNNING,
    val showSettingsSheet: Boolean = false,
    val needsInstallPermissionBanner: Boolean = false,
    val isUpdatingAll: Boolean = false
) {
    val visibleItems: List<StoreAppItem>
        get() {
            val q = searchQuery.trim().lowercase()
            val filtered = if (q.isEmpty()) {
                items
            } else {
                items.filter {
                    it.entry.name.lowercase().contains(q) ||
                        it.entry.packageId.lowercase().contains(q) ||
                        it.entry.summary.lowercase().contains(q)
                }
            }
            return filtered.sortedWith(
                compareBy<StoreAppItem> {
                    when (it.badge) {
                        is InstallBadgeState.UpdateAvailable -> 0
                        is InstallBadgeState.NotInstalled -> 1
                        is InstallBadgeState.Installed -> 2
                    }
                }.thenBy { it.entry.name.lowercase() }
            )
        }

    val outdatedCount: Int
        get() = items.count { it.badge is InstallBadgeState.UpdateAvailable }
}

class StoreViewModel(application: Application) : AndroidViewModel(application) {
    private val appContext = application.applicationContext
    private val settingsStore = SettingsStore(appContext)
    private val repository = CatalogRepository(appContext)

    private var cachedEntries: List<CatalogEntry> = emptyList()
    private val taskStates = mutableMapOf<String, AppTaskState>()

    private val _uiState = MutableStateFlow(StoreUiState())
    val uiState: StateFlow<StoreUiState> = _uiState.asStateFlow()

    private val _confirmIntentEvents = MutableSharedFlow<Intent>(extraBufferCapacity = 8)
    val confirmIntentEvents = _confirmIntentEvents.asSharedFlow()

    private val binderListener = Shizuku.OnBinderReceivedListener { refreshShizukuStatus() }
    private val binderDeadListener = Shizuku.OnBinderDeadListener { refreshShizukuStatus() }
    private val permListener = Shizuku.OnRequestPermissionResultListener { requestCode, grantResult ->
        if (requestCode == ApkInstaller.SHIZUKU_PERMISSION_REQUEST_CODE &&
            grantResult == PackageManager.PERMISSION_GRANTED
        ) {
            refreshShizukuStatus()
        } else {
            refreshShizukuStatus()
        }
    }

    init {
        runCatching {
            Shizuku.addBinderReceivedListenerSticky(binderListener)
            Shizuku.addBinderDeadListener(binderDeadListener)
            Shizuku.addRequestPermissionResultListener(permListener)
        }
        refreshShizukuStatus()

        viewModelScope.launch {
            settingsStore.settingsFlow.collect { loaded ->
                _uiState.update { it.copy(settings = loaded) }
            }
        }

        viewModelScope.launch {
            InstallEventBus.events.collect { event ->
                when (event.status) {
                    PackageInstaller.STATUS_PENDING_USER_ACTION -> {
                        event.confirmIntent?.let { _confirmIntentEvents.tryEmit(it) }
                    }
                    PackageInstaller.STATUS_SUCCESS -> {
                        taskStates[event.packageId] = AppTaskState.Succeeded("Installed")
                        refreshInstalledPackages()
                    }
                    PackageInstaller.STATUS_FAILURE_CONFLICT -> {
                        val msg = "Signature mismatch with existing install. Uninstall the local build first or use a shared keystore."
                        taskStates[event.packageId] = AppTaskState.Failed(msg)
                        rebuildItems()
                    }
                    else -> {
                        val msg = event.message.ifBlank { "Install failed (status ${event.status})" }
                        taskStates[event.packageId] = AppTaskState.Failed(msg)
                        rebuildItems()
                    }
                }
            }
        }

        viewModelScope.launch {
            settingsStore.settingsFlow.first()
            syncCatalog()
        }
    }

    override fun onCleared() {
        runCatching {
            Shizuku.removeBinderReceivedListener(binderListener)
            Shizuku.removeBinderDeadListener(binderDeadListener)
            Shizuku.removeRequestPermissionResultListener(permListener)
        }
        super.onCleared()
    }

    fun refreshShizukuStatus() {
        _uiState.update { it.copy(shizukuStatus = ApkInstaller.getShizukuStatus()) }
    }

    fun requestShizukuPermission() {
        ApkInstaller.requestShizukuPermission()
    }

    fun setSearchQuery(query: String) {
        _uiState.update { it.copy(searchQuery = query) }
    }

    fun setSettingsOpen(open: Boolean) {
        if (open) refreshShizukuStatus()
        _uiState.update { it.copy(showSettingsSheet = open) }
    }

    fun dismissUnknownSourcesBanner() {
        _uiState.update { it.copy(needsInstallPermissionBanner = false) }
    }

    fun saveSettings(
        catalogUrl: String,
        githubToken: String,
        themeMode: AppThemeMode,
        dynamicColor: Boolean,
        preferShizuku: Boolean
    ) {
        viewModelScope.launch {
            settingsStore.saveSettings(
                catalogUrl = catalogUrl,
                githubToken = githubToken,
                themeMode = themeMode,
                dynamicColor = dynamicColor,
                preferShizuku = preferShizuku
            )
            _uiState.update { it.copy(showSettingsSheet = false) }
            syncCatalog()
        }
    }

    fun syncCatalog() {
        if (_uiState.value.isSyncing) return
        viewModelScope.launch {
            _uiState.update { it.copy(isSyncing = true, statusText = "Syncing catalog…") }
            val currentSettings = _uiState.value.settings
            runCatching {
                repository.syncCatalog(currentSettings.catalogUrl, currentSettings.githubToken)
            }.onSuccess { outcome ->
                cachedEntries = outcome.catalog.entries
                val items = attachTaskStates(repository.inspectAndroidApps(cachedEntries))
                _uiState.update {
                    it.copy(
                        isSyncing = false,
                        fromCache = outcome.fromCache,
                        statusText = outcome.statusMessage,
                        items = items
                    )
                }
            }.onFailure { err ->
                _uiState.update {
                    it.copy(
                        isSyncing = false,
                        statusText = "Sync failed: ${err.message ?: "Unknown error"}"
                    )
                }
            }
        }
    }

    fun refreshInstalledPackages() {
        if (cachedEntries.isEmpty()) return
        rebuildItems()
        val canInstall = appContext.packageManager.canRequestPackageInstalls()
        if (canInstall) {
            _uiState.update { it.copy(needsInstallPermissionBanner = false) }
        }
    }

    fun installOrUpdate(entry: CatalogEntry) {
        val currentState = taskStates[entry.packageId]
        if (currentState is AppTaskState.Downloading ||
            currentState is AppTaskState.Verifying ||
            currentState is AppTaskState.Installing
        ) {
            return
        }

        val settings = _uiState.value.settings
        val useShizuku = settings.preferShizuku && _uiState.value.shizukuStatus == ShizukuStatus.READY
        if (!useShizuku && !appContext.packageManager.canRequestPackageInstalls()) {
            _uiState.update { it.copy(needsInstallPermissionBanner = true) }
            return
        }

        viewModelScope.launch {
            runInstallFlow(entry, settings)
        }
    }

    fun updateAllOutdated() {
        if (_uiState.value.isUpdatingAll) return
        val outdated = _uiState.value.items
            .filter { it.badge is InstallBadgeState.UpdateAvailable }
            .map { it.entry }
        if (outdated.isEmpty()) return

        val settings = _uiState.value.settings
        val useShizuku = settings.preferShizuku && _uiState.value.shizukuStatus == ShizukuStatus.READY
        if (!useShizuku && !appContext.packageManager.canRequestPackageInstalls()) {
            _uiState.update { it.copy(needsInstallPermissionBanner = true) }
            return
        }

        viewModelScope.launch {
            _uiState.update { it.copy(isUpdatingAll = true) }
            for (entry in outdated) {
                runInstallFlow(entry, settings)
            }
            _uiState.update { it.copy(isUpdatingAll = false) }
        }
    }

    private suspend fun runInstallFlow(entry: CatalogEntry, settings: StoreSettings) {
        taskStates[entry.packageId] = AppTaskState.Downloading(0L, -1L)
        rebuildItems()

        runCatching {
            val apk = repository.downloadAndVerifyApk(
                entry = entry,
                token = settings.githubToken,
                onProgress = { read, total ->
                    taskStates[entry.packageId] = AppTaskState.Downloading(read, total)
                    rebuildItems()
                },
                onVerifying = {
                    taskStates[entry.packageId] = AppTaskState.Verifying
                    rebuildItems()
                }
            )
            taskStates[entry.packageId] = AppTaskState.Installing
            rebuildItems()
            ApkInstaller.installApk(
                context = appContext,
                apkFile = apk,
                packageId = entry.packageId,
                preferShizuku = settings.preferShizuku
            )
        }.onFailure { err ->
            taskStates[entry.packageId] = AppTaskState.Failed(
                err.message ?: "Download or install failed"
            )
            rebuildItems()
        }
    }

    private fun rebuildItems() {
        val inspected = attachTaskStates(repository.inspectAndroidApps(cachedEntries))
        _uiState.update { it.copy(items = inspected) }
    }

    private fun attachTaskStates(base: List<StoreAppItem>): List<StoreAppItem> =
        base.map { item ->
            item.copy(taskState = taskStates[item.entry.packageId] ?: AppTaskState.Idle)
        }
}
