package com.vibecoding.musicplayer.ui.theme

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.Immutable
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.graphics.Color
import com.vibecoding.musicplayer.data.AppThemeMode

@Immutable
data class PlayerPalette(
    val canvas: Color,
    val surface: Color,
    val surfaceVariant: Color,
    val border: Color,
    val fg: Color,
    val secondary: Color,
    val meta: Color,
    val active: Color,
    val selBg: Color,
    val selFg: Color,
    val error: Color,
    val isDark: Boolean,
)

val DarkPlayerPalette = PlayerPalette(
    canvas = CanvasDark,
    surface = SurfaceDark,
    surfaceVariant = SurfaceVariantDark,
    border = BorderSubtleDark,
    fg = TextPrimaryDark,
    secondary = TextSecondaryDark,
    meta = MetaDark,
    active = ActiveDark,
    selBg = SelectionBg,
    selFg = SelectionFg,
    error = ErrorRedDark,
    isDark = true,
)

val AmoledPlayerPalette = PlayerPalette(
    canvas = CanvasAmoled,
    surface = SurfaceAmoled,
    surfaceVariant = SurfaceVariantAmoled,
    border = BorderSubtleAmoled,
    fg = TextPrimaryDark,
    secondary = TextSecondaryDark,
    meta = MetaDark,
    active = ActiveDark,
    selBg = SelectionBg,
    selFg = SelectionFg,
    error = ErrorRedDark,
    isDark = true,
)

val LightPlayerPalette = PlayerPalette(
    canvas = CanvasLight,
    surface = SurfaceLight,
    surfaceVariant = SurfaceVariantLight,
    border = BorderSubtleLight,
    fg = TextPrimaryLight,
    secondary = TextSecondaryLight,
    meta = MetaLight,
    active = ActiveLight,
    selBg = SelectionBg,
    selFg = SelectionFg,
    error = ErrorRedLight,
    isDark = false,
)

val LocalPlayerPalette = staticCompositionLocalOf { DarkPlayerPalette }

private val MatteDarkScheme = darkColorScheme(
    primary = TextPrimaryDark,
    onPrimary = CanvasDark,
    primaryContainer = SelectionBg,
    onPrimaryContainer = SelectionFg,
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
    primaryContainer = SelectionBg,
    onPrimaryContainer = SelectionFg,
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
    primary = ActiveLight,
    onPrimary = SurfaceLight,
    primaryContainer = SelectionBg,
    onPrimaryContainer = SelectionFg,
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
fun MinimalMusicPlayerTheme(
    themeMode: AppThemeMode = AppThemeMode.DARK,
    content: @Composable () -> Unit,
) {
    val systemDark = isSystemInDarkTheme()
    val palette = when (themeMode) {
        AppThemeMode.SYSTEM -> if (systemDark) DarkPlayerPalette else LightPlayerPalette
        AppThemeMode.DARK -> DarkPlayerPalette
        AppThemeMode.AMOLED -> AmoledPlayerPalette
        AppThemeMode.LIGHT -> LightPlayerPalette
    }
    val scheme = when (themeMode) {
        AppThemeMode.SYSTEM -> if (systemDark) MatteDarkScheme else CrispLightScheme
        AppThemeMode.DARK -> MatteDarkScheme
        AppThemeMode.AMOLED -> AmoledScheme
        AppThemeMode.LIGHT -> CrispLightScheme
    }

    CompositionLocalProvider(LocalPlayerPalette provides palette) {
        MaterialTheme(
            colorScheme = scheme,
            typography = AppTypography,
            content = content,
        )
    }
}
