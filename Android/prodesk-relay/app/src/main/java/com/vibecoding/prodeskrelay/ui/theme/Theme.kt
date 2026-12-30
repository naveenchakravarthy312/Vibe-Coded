package com.vibecoding.prodeskrelay.ui.theme

import android.os.Build
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.dynamicDarkColorScheme
import androidx.compose.material3.dynamicLightColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import com.vibecoding.prodeskrelay.model.AppThemeMode

val MatteDarkColorScheme = darkColorScheme(
    primary = AccentCyanDark,
    onPrimary = CanvasDark,
    primaryContainer = SelectionHighlightDark,
    onPrimaryContainer = TextPrimaryDark,
    secondary = AccentBlueDark,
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

val AmoledColorScheme = darkColorScheme(
    primary = AccentCyanDark,
    onPrimary = CanvasAmoled,
    primaryContainer = SelectionHighlightDark,
    onPrimaryContainer = TextPrimaryDark,
    secondary = AccentBlueDark,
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

val LightColorScheme = lightColorScheme(
    primary = AccentCyanLight,
    onPrimary = Color.White,
    primaryContainer = SelectionHighlightLight,
    onPrimaryContainer = TextPrimaryLight,
    secondary = AccentBlueLight,
    onSecondary = Color.White,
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
fun ProDeskRelayTheme(
    themeMode: AppThemeMode = AppThemeMode.DARK,
    dynamicColor: Boolean = true,
    content: @Composable () -> Unit,
) {
    val context = LocalContext.current
    val systemInDark = isSystemInDarkTheme()

    val isDark = when (themeMode) {
        AppThemeMode.SYSTEM -> systemInDark
        AppThemeMode.LIGHT -> false
        AppThemeMode.DARK, AppThemeMode.AMOLED -> true
    }

    val supportsDynamic = dynamicColor && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S

    val colorScheme = when {
        supportsDynamic && isDark && themeMode == AppThemeMode.AMOLED -> {
            dynamicDarkColorScheme(context).copy(
                background = CanvasAmoled,
                surface = SurfaceAmoled,
                surfaceVariant = SurfaceVariantAmoled,
                outline = BorderSubtleAmoled,
            )
        }
        supportsDynamic && isDark -> {
            dynamicDarkColorScheme(context).copy(
                background = CanvasDark,
                surface = SurfaceDark,
                surfaceVariant = SurfaceVariantDark,
                outline = BorderSubtleDark,
            )
        }
        supportsDynamic && !isDark -> {
            dynamicLightColorScheme(context).copy(
                background = CanvasLight,
                surface = SurfaceLight,
                surfaceVariant = SurfaceVariantLight,
                outline = BorderSubtleLight,
            )
        }
        themeMode == AppThemeMode.AMOLED -> AmoledColorScheme
        isDark -> MatteDarkColorScheme
        else -> LightColorScheme
    }

    MaterialTheme(
        colorScheme = colorScheme,
        typography = RelayTypography,
        content = content,
    )
}
