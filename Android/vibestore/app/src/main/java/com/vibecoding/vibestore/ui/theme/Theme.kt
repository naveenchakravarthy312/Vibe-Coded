package com.vibecoding.vibestore.ui.theme

import android.app.Activity
import android.os.Build
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.dynamicDarkColorScheme
import androidx.compose.material3.dynamicLightColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.SideEffect
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalView
import androidx.core.view.WindowCompat

enum class AppThemeMode(val label: String) {
    DARK("Matte Dark"),
    AMOLED("AMOLED"),
    LIGHT("Light"),
    SYSTEM("System")
}

data class VibeStoreExtras(
    val success: Color = SuccessGreenDark,
    val muted: Color = TextMutedDark,
    val isDark: Boolean = true
)

val LocalVibeStoreExtras = staticCompositionLocalOf { VibeStoreExtras() }

val MatteDarkColorScheme = darkColorScheme(
    primary = AccentCyanDark,
    onPrimary = CanvasDark,
    primaryContainer = SelectionHighlightDark,
    onPrimaryContainer = TextPrimaryDark,
    secondary = AccentPurpleDark,
    onSecondary = Color.White,
    secondaryContainer = Color(0xFF2E2640),
    onSecondaryContainer = TextPrimaryDark,
    tertiary = AccentBlueDark,
    onTertiary = CanvasDark,
    background = CanvasDark,
    onBackground = TextPrimaryDark,
    surface = SurfaceDark,
    onSurface = TextPrimaryDark,
    surfaceVariant = SurfaceVariantDark,
    onSurfaceVariant = TextSecondaryDark,
    outline = BorderSubtleDark,
    outlineVariant = BorderSubtleDark,
    error = ErrorRedDark,
    onError = Color.White
)

val AmoledColorScheme = darkColorScheme(
    primary = AccentCyanDark,
    onPrimary = CanvasAmoled,
    primaryContainer = SelectionHighlightDark,
    onPrimaryContainer = TextPrimaryDark,
    secondary = AccentPurpleDark,
    onSecondary = Color.White,
    secondaryContainer = Color(0xFF261F36),
    onSecondaryContainer = TextPrimaryDark,
    tertiary = AccentBlueDark,
    onTertiary = CanvasAmoled,
    background = CanvasAmoled,
    onBackground = TextPrimaryDark,
    surface = SurfaceAmoled,
    onSurface = TextPrimaryDark,
    surfaceVariant = SurfaceVariantAmoled,
    onSurfaceVariant = TextSecondaryDark,
    outline = BorderSubtleAmoled,
    outlineVariant = BorderSubtleAmoled,
    error = ErrorRedDark,
    onError = Color.White
)

val LightColorScheme = lightColorScheme(
    primary = AccentCyanLight,
    onPrimary = Color.White,
    primaryContainer = SelectionHighlightLight,
    onPrimaryContainer = TextPrimaryLight,
    secondary = AccentPurpleLight,
    onSecondary = Color.White,
    secondaryContainer = Color(0xFFE7DFF6),
    onSecondaryContainer = TextPrimaryLight,
    tertiary = AccentBlueLight,
    onTertiary = Color.White,
    background = CanvasLight,
    onBackground = TextPrimaryLight,
    surface = SurfaceLight,
    onSurface = TextPrimaryLight,
    surfaceVariant = SurfaceVariantLight,
    onSurfaceVariant = TextSecondaryLight,
    outline = BorderSubtleLight,
    outlineVariant = BorderSubtleLight,
    error = ErrorRedLight,
    onError = Color.White
)

@Composable
fun VibeStoreTheme(
    themeMode: AppThemeMode = AppThemeMode.DARK,
    dynamicColor: Boolean = false,
    content: @Composable () -> Unit
) {
    val context = LocalContext.current
    val systemDark = isSystemInDarkTheme()
    val isDark = when (themeMode) {
        AppThemeMode.SYSTEM -> systemDark
        AppThemeMode.LIGHT -> false
        AppThemeMode.DARK, AppThemeMode.AMOLED -> true
    }

    val supportsDynamic = dynamicColor && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S
    val colorScheme = when {
        supportsDynamic && themeMode == AppThemeMode.AMOLED -> {
            dynamicDarkColorScheme(context).copy(
                background = CanvasAmoled,
                surface = SurfaceAmoled,
                surfaceVariant = SurfaceVariantAmoled,
                outline = BorderSubtleAmoled
            )
        }
        supportsDynamic && isDark -> {
            dynamicDarkColorScheme(context).copy(
                background = CanvasDark,
                surface = SurfaceDark,
                surfaceVariant = SurfaceVariantDark,
                outline = BorderSubtleDark
            )
        }
        supportsDynamic && !isDark -> {
            dynamicLightColorScheme(context).copy(
                background = CanvasLight,
                surface = SurfaceLight,
                surfaceVariant = SurfaceVariantLight,
                outline = BorderSubtleLight
            )
        }
        themeMode == AppThemeMode.AMOLED -> AmoledColorScheme
        isDark -> MatteDarkColorScheme
        else -> LightColorScheme
    }

    val extras = if (isDark) {
        VibeStoreExtras(
            success = SuccessGreenDark,
            muted = TextMutedDark,
            isDark = true
        )
    } else {
        VibeStoreExtras(
            success = SuccessGreenLight,
            muted = TextMutedLight,
            isDark = false
        )
    }

    val view = LocalView.current
    if (!view.isInEditMode) {
        SideEffect {
            val window = (view.context as? Activity)?.window
            if (window != null) {
                val controller = WindowCompat.getInsetsController(window, view)
                controller.isAppearanceLightStatusBars = !isDark
                controller.isAppearanceLightNavigationBars = !isDark
            }
        }
    }

    CompositionLocalProvider(LocalVibeStoreExtras provides extras) {
        MaterialTheme(
            colorScheme = colorScheme,
            typography = VibeStoreTypography,
            content = content
        )
    }
}
