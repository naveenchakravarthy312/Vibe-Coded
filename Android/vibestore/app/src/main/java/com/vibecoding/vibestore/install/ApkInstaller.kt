package com.vibecoding.vibestore.install

import android.annotation.SuppressLint
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.IntentSender
import android.content.pm.PackageInstaller
import android.content.pm.PackageManager
import android.os.Build
import android.os.IBinder
import android.os.IInterface
import com.vibecoding.vibestore.data.ShizukuStatus
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import rikka.shizuku.Shizuku
import rikka.shizuku.ShizukuBinderWrapper
import java.io.File
import java.io.FileInputStream
import java.io.OutputStream

object ApkInstaller {
    const val SHIZUKU_PERMISSION_REQUEST_CODE = 9001

    fun getShizukuStatus(): ShizukuStatus {
        return try {
            if (!Shizuku.pingBinder()) {
                ShizukuStatus.NOT_RUNNING
            } else if (Shizuku.checkSelfPermission() == PackageManager.PERMISSION_GRANTED) {
                ShizukuStatus.READY
            } else {
                ShizukuStatus.PERMISSION_REQUIRED
            }
        } catch (_: Throwable) {
            ShizukuStatus.NOT_RUNNING
        }
    }

    fun requestShizukuPermission() {
        runCatching {
            if (Shizuku.pingBinder() && Shizuku.checkSelfPermission() != PackageManager.PERMISSION_GRANTED) {
                Shizuku.requestPermission(SHIZUKU_PERMISSION_REQUEST_CODE)
            }
        }
    }

    suspend fun installApk(
        context: Context,
        apkFile: File,
        packageId: String,
        preferShizuku: Boolean
    ): Boolean = withContext(Dispatchers.IO) {
        if (preferShizuku && getShizukuStatus() == ShizukuStatus.READY) {
            val shizukuOk = runCatching {
                installViaShizuku(context, apkFile, packageId)
            }.getOrDefault(false)
            if (shizukuOk) return@withContext true
        }
        installViaStandardPackageInstaller(context, apkFile, packageId)
        false
    }

    private fun buildResultIntentSender(context: Context, packageId: String): IntentSender {
        val callbackIntent = Intent(context, InstallResultReceiver::class.java).apply {
            action = InstallResultReceiver.ACTION_INSTALL_COMMIT
            putExtra(InstallResultReceiver.EXTRA_TARGET_PACKAGE, packageId)
        }
        val flags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_MUTABLE
        } else {
            PendingIntent.FLAG_UPDATE_CURRENT
        }
        val pending = PendingIntent.getBroadcast(
            context,
            packageId.hashCode(),
            callbackIntent,
            flags
        )
        return pending.intentSender
    }

    private fun buildSessionParams(packageId: String): PackageInstaller.SessionParams {
        val params = PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL)
        params.setAppPackageName(packageId)
        params.setInstallReason(PackageManager.INSTALL_REASON_USER)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            params.setRequireUserAction(PackageInstaller.SessionParams.USER_ACTION_NOT_REQUIRED)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            params.setPackageSource(PackageInstaller.PACKAGE_SOURCE_STORE)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            params.setRequestUpdateOwnership(true)
        }
        return params
    }

    private fun installViaStandardPackageInstaller(
        context: Context,
        apkFile: File,
        packageId: String
    ) {
        val installer = context.packageManager.packageInstaller
        val params = buildSessionParams(packageId)

        val sessionId = installer.createSession(params)
        val session = installer.openSession(sessionId)
        try {
            session.openWrite("base.apk", 0, apkFile.length()).use { out ->
                FileInputStream(apkFile).use { input ->
                    input.copyTo(out)
                }
                session.fsync(out)
            }
            session.commit(buildResultIntentSender(context, packageId))
        } catch (t: Throwable) {
            session.abandon()
            throw t
        } finally {
            session.close()
        }
    }

    /**
     * Silent background install via Shizuku's privileged binder without modifying app data or
     * Room databases (uses MODE_FULL_INSTALL in-place update through IPackageInstaller).
     */
    @SuppressLint("PrivateApi", "DiscouragedPrivateApi")
    private fun installViaShizuku(
        context: Context,
        apkFile: File,
        packageId: String
    ): Boolean {
        val serviceManagerCls = Class.forName("android.os.ServiceManager")
        val getService = serviceManagerCls.getMethod("getService", String::class.java)
        val pmBinder = getService.invoke(null, "package") as? IBinder ?: return false

        val iPmStub = Class.forName("android.content.pm.IPackageManager\$Stub")
        val pm = iPmStub.getMethod("asInterface", IBinder::class.java)
            .invoke(null, ShizukuBinderWrapper(pmBinder)) ?: return false

        val rawInstaller = pm.javaClass.getMethod("getPackageInstaller").invoke(pm) as? IInterface
            ?: return false
        val iPiStub = Class.forName("android.content.pm.IPackageInstaller\$Stub")
        val privilegedPi = iPiStub.getMethod("asInterface", IBinder::class.java)
            .invoke(null, ShizukuBinderWrapper(rawInstaller.asBinder())) ?: return false

        val installerPackage = if (Shizuku.getUid() == 2000) "com.android.shell" else context.packageName
        val userId = android.os.Process.myUserHandle().hashCode()
        val params = buildSessionParams(packageId)

        // Android 12+ (API 31+) uses 4-arg createSession(params, installerPkg, attributionTag, userId);
        // older Android uses 3-arg createSession(params, installerPkg, userId).
        val createSession4 = privilegedPi.javaClass.methods.firstOrNull {
            it.name == "createSession" && it.parameterCount == 4
        }
        val createSession3 = privilegedPi.javaClass.methods.firstOrNull {
            it.name == "createSession" && it.parameterCount == 3
        }
        val sessionId = when {
            createSession4 != null -> createSession4.invoke(
                privilegedPi,
                params,
                installerPackage,
                null,
                userId
            ) as Int
            createSession3 != null -> createSession3.invoke(
                privilegedPi,
                params,
                installerPackage,
                userId
            ) as Int
            else -> return false
        }

        val openSessionMethod = privilegedPi.javaClass.getMethod("openSession", Int::class.javaPrimitiveType)
        val rawSession = openSessionMethod.invoke(privilegedPi, sessionId) as IInterface
        val iSessionStub = Class.forName("android.content.pm.IPackageInstallerSession\$Stub")
        val privilegedSession = iSessionStub.getMethod("asInterface", IBinder::class.java)
            .invoke(null, ShizukuBinderWrapper(rawSession.asBinder()))

        // Wrap privileged IPackageInstallerSession inside Android's PackageInstaller.Session
        val sessionCtor = PackageInstaller.Session::class.java.getDeclaredConstructor(
            Class.forName("android.content.pm.IPackageInstallerSession")
        ).apply { isAccessible = true }
        val session = sessionCtor.newInstance(privilegedSession) as PackageInstaller.Session

        try {
            val out: OutputStream = session.openWrite("base.apk", 0, apkFile.length())
            out.use { stream ->
                FileInputStream(apkFile).use { input ->
                    input.copyTo(stream)
                }
                session.fsync(stream)
            }
            session.commit(buildResultIntentSender(context, packageId))
        } catch (t: Throwable) {
            runCatching { session.abandon() }
            throw t
        } finally {
            session.close()
        }
        return true
    }
}
