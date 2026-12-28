package com.vibecoding.ytdownloader.ui.theme

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color

enum class AppThemeMode(val label: String) {
    SYSTEM("System"),
    DARK("Matte Dark"),
    AMOLED("AMOLED"),
    LIGHT("Light"),
}

private val MatteDarkScheme = darkColorScheme(
    primary = TextPrimaryDark,
    onPrimary = CanvasDark,
    primaryContainer = SelectionHighlightDark,
    onPrimaryContainer = TextPrimaryDark,
    secondary = TextSecondaryDark,
    onSecondary = CanvasDark,
    background = CanvasDark,
    onBackground = TextPrimaryDark,
    surface = SurfaceDark,
    onSurface = TextPrimaryDark,
    surfaceVariant = SurfaceVariantDark,
    onSurfaceVariant = TextSecondaryDark,
    outline = BorderSubtleDark,
    error = ErrorRedDark,
    onError = Color.White,
)

private val AmoledScheme = darkColorScheme(
    primary = TextPrimaryDark,
    onPrimary = CanvasAmoled,
    primaryContainer = SelectionHighlightDark,
    onPrimaryContainer = TextPrimaryDark,
    secondary = TextSecondaryDark,
    onSecondary = CanvasAmoled,
    background = CanvasAmoled,
    onBackground = TextPrimaryDark,
    surface = SurfaceAmoled,
    onSurface = TextPrimaryDark,
    surfaceVariant = SurfaceVariantAmoled,
    onSurfaceVariant = TextSecondaryDark,
    outline = BorderSubtleAmoled,
    error = ErrorRedDark,
    onError = Color.White,
)

private val CrispLightScheme = lightColorScheme(
    primary = TextPrimaryLight,
    onPrimary = SurfaceLight,
    primaryContainer = SelectionHighlightLight,
    onPrimaryContainer = TextPrimaryLight,
    secondary = TextSecondaryLight,
    onSecondary = SurfaceLight,
    background = CanvasLight,
    onBackground = TextPrimaryLight,
    surface = SurfaceLight,
    onSurface = TextPrimaryLight,
    surfaceVariant = SurfaceVariantLight,
    onSurfaceVariant = TextSecondaryLight,
    outline = BorderSubtleLight,
    error = ErrorRedLight,
    onError = Color.White,
)

@Composable
fun YtDownloaderTheme(
    themeMode: AppThemeMode = AppThemeMode.DARK,
    content: @Composable () -> Unit,
) {
    val systemDark = isSystemInDarkTheme()
    val scheme = when (themeMode) {
        AppThemeMode.SYSTEM -> if (systemDark) MatteDarkScheme else CrispLightScheme
        AppThemeMode.DARK -> MatteDarkScheme
        AppThemeMode.AMOLED -> AmoledScheme
        AppThemeMode.LIGHT -> CrispLightScheme
    }

    MaterialTheme(
        colorScheme = scheme,
        typography = AppTypography,
        content = content,
    )
}
