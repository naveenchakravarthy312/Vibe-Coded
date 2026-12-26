package com.vibecoding.vibestore.ui

import android.app.Application
import android.content.Intent
import android.content.pm.PackageInstaller
import android.content.pm.PackageManager
import android.os.SystemClock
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
import com.vibecoding.vibestore.install.InstallLaunchResult
import com.vibecoding.vibestore.ui.theme.AppThemeMode
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.CompletableDeferred
import kotlinx.coroutines.Job
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import kotlinx.coroutines.withTimeoutOrNull
import rikka.shizuku.Shizuku
import java.util.concurrent.ConcurrentHashMap

data class PendingInstallConfirmation(
    val packageId: String,
    val intent: Intent
)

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

    @Volatile
    private var cachedEntries: List<CatalogEntry> = emptyList()
    private val taskStates = ConcurrentHashMap<String, AppTaskState>()
    private val activePackages = ConcurrentHashMap.newKeySet<String>()
    private val pendingInstallCompletions = ConcurrentHashMap<String, CompletableDeferred<Unit>>()
    private var syncJob: Job? = null

    private val _uiState = MutableStateFlow(StoreUiState())
    val uiState: StateFlow<StoreUiState> = _uiState.asStateFlow()

    private val _pendingConfirmations = MutableStateFlow<List<PendingInstallConfirmation>>(emptyList())
    val pendingConfirmations: StateFlow<List<PendingInstallConfirmation>> = _pendingConfirmations.asStateFlow()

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
                        val confirmIntent = event.confirmIntent
                        if (confirmIntent != null) {
                            _pendingConfirmations.update { queue ->
                                queue + PendingInstallConfirmation(event.packageId, confirmIntent)
                            }
                        } else {
                            failInstall(
                                event.packageId,
                                "System confirmation required but no confirmation intent was provided"
                            )
                        }
                    }
                    PackageInstaller.STATUS_SUCCESS -> {
                        completeInstallSuccess(event.packageId)
                    }
                    PackageInstaller.STATUS_FAILURE_CONFLICT -> {
                        val msg = "Signature mismatch with existing install. Uninstall the local build first or use a shared keystore."
                        failInstall(event.packageId, msg)
                    }
                    else -> {
                        val msg = event.message.ifBlank { "Install failed (status ${event.status})" }
                        failInstall(event.packageId, msg)
                    }
                }
            }
        }

        syncCatalog(force = true)
    }

    override fun onCleared() {
        runCatching {
            Shizuku.removeBinderReceivedListener(binderListener)
            Shizuku.removeBinderDeadListener(binderDeadListener)
            Shizuku.removeRequestPermissionResultListener(permListener)
        }
        super.onCleared()
    }

    fun consumeNextPendingConfirmation(): PendingInstallConfirmation? {
        var next: PendingInstallConfirmation? = null
        _pendingConfirmations.update { queue ->
            if (queue.isEmpty()) {
                queue
            } else {
                next = queue.first()
                queue.drop(1)
            }
        }
        return next
    }

    fun onConfirmationLaunchFailed(packageId: String, reason: String) {
        failInstall(packageId, "Unable to launch installer prompt: $reason")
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
            runCatching {
                settingsStore.saveSettings(
                    catalogUrl = catalogUrl,
                    githubToken = githubToken,
                    themeMode = themeMode,
                    dynamicColor = dynamicColor,
                    preferShizuku = preferShizuku
                )
            }.onSuccess {
                _uiState.update { it.copy(showSettingsSheet = false) }
                syncCatalog(force = true)
            }.onFailure { err ->
                _uiState.update {
                    it.copy(
                        statusText = "Failed to save settings: ${err.message ?: "Encryption error"}"
                    )
                }
            }
        }
    }

    fun syncCatalog() {
        syncCatalog(force = false)
    }

    fun syncCatalog(force: Boolean) {
        if (!force && syncJob?.isActive == true) return
        if (force) {
            syncJob?.cancel()
        }
        syncJob = viewModelScope.launch {
            _uiState.update { it.copy(isSyncing = true, statusText = "Syncing catalog…") }
            val currentSettings = settingsStore.settingsFlow.first()
            _uiState.update { it.copy(settings = currentSettings) }
            try {
                val outcome = repository.syncCatalog(currentSettings.catalogUrl, currentSettings.githubToken)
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
            } catch (e: CancellationException) {
                throw e
            } catch (err: Exception) {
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
        if (activePackages.contains(entry.packageId)) {
            return
        }

        val settings = _uiState.value.settings
        val useShizuku = settings.preferShizuku && _uiState.value.shizukuStatus == ShizukuStatus.READY
        if (!useShizuku && !appContext.packageManager.canRequestPackageInstalls()) {
            _uiState.update { it.copy(needsInstallPermissionBanner = true) }
            return
        }

        viewModelScope.launch {
            runInstallFlow(entry, settings, awaitCompletion = false)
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
            try {
                for (entry in outdated) {
                    runInstallFlow(entry, settings, awaitCompletion = true)
                }
            } finally {
                _uiState.update { it.copy(isUpdatingAll = false) }
            }
        }
    }

    private suspend fun runInstallFlow(
        entry: CatalogEntry,
        settings: StoreSettings,
        awaitCompletion: Boolean
    ) {
        if (!activePackages.add(entry.packageId)) {
            return
        }

        updateTaskState(entry.packageId, AppTaskState.Downloading(0L, -1L))
        var completionDeferred: CompletableDeferred<Unit>? = null
        var lastProgressUpdateMs = 0L

        try {
            val apk = repository.downloadAndVerifyApk(
                entry = entry,
                token = settings.githubToken,
                onProgress = { read, total ->
                    val now = SystemClock.elapsedRealtime()
                    if (now - lastProgressUpdateMs >= PROGRESS_THROTTLE_MS ||
                        (total > 0L && read >= total)
                    ) {
                        lastProgressUpdateMs = now
                        updateTaskState(entry.packageId, AppTaskState.Downloading(read, total))
                    }
                },
                onVerifying = {
                    updateTaskState(entry.packageId, AppTaskState.Verifying)
                }
            )
            updateTaskState(entry.packageId, AppTaskState.Installing)
            if (awaitCompletion) {
                completionDeferred = CompletableDeferred()
                pendingInstallCompletions[entry.packageId] = completionDeferred
            }
            when (val launchResult = ApkInstaller.installApk(
                context = appContext,
                apkFile = apk,
                packageId = entry.packageId,
                preferShizuku = settings.preferShizuku
            )) {
                InstallLaunchResult.CompletedViaShizukuPm -> {
                    completeInstallSuccess(entry.packageId)
                }
                InstallLaunchResult.CommittedViaShizuku -> {
                    if (completionDeferred != null) {
                        awaitInstallCompletion(entry.packageId, completionDeferred)
                    }
                }
                is InstallLaunchResult.CommittedViaStandard -> {
                    if (launchResult.shizukuFallbackReason != null) {
                        _uiState.update {
                            it.copy(
                                statusText = "Shizuku fallback (${launchResult.shizukuFallbackReason}); using system installer"
                            )
                        }
                    }
                    if (completionDeferred != null) {
                        awaitInstallCompletion(entry.packageId, completionDeferred)
                    }
                }
                is InstallLaunchResult.NeedsInstallPermission -> {
                    _uiState.update { it.copy(needsInstallPermissionBanner = true) }
                    failInstall(entry.packageId, launchResult.reason)
                }
            }
        } catch (e: CancellationException) {
            pendingInstallCompletions.remove(entry.packageId)?.cancel()
            activePackages.remove(entry.packageId)
            throw e
        } catch (err: Exception) {
            failInstall(entry.packageId, err.message ?: "Download or install failed")
        }
    }

    private suspend fun awaitInstallCompletion(
        packageId: String,
        deferred: CompletableDeferred<Unit>
    ) {
        val finished = withTimeoutOrNull(INSTALL_COMPLETION_TIMEOUT_MS) {
            deferred.await()
        }
        if (finished == null) {
            failInstall(packageId, "Install confirmation timed out")
        }
    }

    private fun completeInstallSuccess(packageId: String) {
        taskStates[packageId] = AppTaskState.Succeeded("Installed")
        activePackages.remove(packageId)
        pendingInstallCompletions.remove(packageId)?.complete(Unit)
        refreshInstalledPackages()
    }

    private fun failInstall(packageId: String, message: String) {
        activePackages.remove(packageId)
        pendingInstallCompletions.remove(packageId)?.complete(Unit)
        updateTaskState(packageId, AppTaskState.Failed(message))
    }

    private fun updateTaskState(packageId: String, state: AppTaskState) {
        taskStates[packageId] = state
        _uiState.update { ui ->
            ui.copy(
                items = ui.items.map { item ->
                    if (item.entry.packageId == packageId) {
                        item.copy(taskState = state)
                    } else {
                        item
                    }
                }
            )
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

    companion object {
        private const val PROGRESS_THROTTLE_MS = 100L
        private const val INSTALL_COMPLETION_TIMEOUT_MS = 180_000L
    }
}
