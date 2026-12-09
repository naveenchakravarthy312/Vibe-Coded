package com.vibecoding.vibestore.ui.theme

import androidx.compose.material3.Typography
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.sp
import com.vibecoding.vibestore.R

val VibeStoreMonoFontFamily = FontFamily(
    Font(R.font.jetbrains_mono_regular, FontWeight.Normal),
    Font(R.font.jetbrains_mono_medium, FontWeight.Medium),
    Font(R.font.jetbrains_mono_semibold, FontWeight.SemiBold),
    Font(R.font.jetbrains_mono_bold, FontWeight.Bold)
)

val VibeStoreSansFontFamily = FontFamily(
    Font(R.font.roboto_regular, FontWeight.Normal),
    Font(R.font.roboto_medium, FontWeight.Medium),
    Font(R.font.roboto_bold, FontWeight.SemiBold),
    Font(R.font.roboto_bold, FontWeight.Bold)
)

private val BaseTypography = Typography()

val VibeStoreTypography = Typography(
    displayLarge = BaseTypography.displayLarge.copy(fontFamily = VibeStoreSansFontFamily),
    displayMedium = BaseTypography.displayMedium.copy(fontFamily = VibeStoreSansFontFamily),
    displaySmall = BaseTypography.displaySmall.copy(fontFamily = VibeStoreSansFontFamily),
    headlineLarge = BaseTypography.headlineLarge.copy(fontFamily = VibeStoreSansFontFamily),
    headlineMedium = BaseTypography.headlineMedium.copy(fontFamily = VibeStoreSansFontFamily),
    headlineSmall = BaseTypography.headlineSmall.copy(fontFamily = VibeStoreSansFontFamily),
    titleLarge = TextStyle(
        fontFamily = VibeStoreSansFontFamily,
        fontWeight = FontWeight.SemiBold,
        fontSize = 20.sp,
        lineHeight = 26.sp,
        letterSpacing = 0.sp
    ),
    titleMedium = TextStyle(
        fontFamily = VibeStoreSansFontFamily,
        fontWeight = FontWeight.SemiBold,
        fontSize = 16.sp,
        lineHeight = 22.sp,
        letterSpacing = 0.1.sp
    ),
    titleSmall = BaseTypography.titleSmall.copy(fontFamily = VibeStoreSansFontFamily),
    bodyLarge = TextStyle(
        fontFamily = VibeStoreSansFontFamily,
        fontWeight = FontWeight.Normal,
        fontSize = 15.sp,
        lineHeight = 22.sp
    ),
    bodyMedium = TextStyle(
        fontFamily = VibeStoreSansFontFamily,
        fontWeight = FontWeight.Normal,
        fontSize = 13.sp,
        lineHeight = 18.sp
    ),
    bodySmall = TextStyle(
        fontFamily = VibeStoreMonoFontFamily,
        fontWeight = FontWeight.Normal,
        fontSize = 12.sp,
        lineHeight = 16.sp
    ),
    labelLarge = TextStyle(
        fontFamily = VibeStoreSansFontFamily,
        fontWeight = FontWeight.Medium,
        fontSize = 13.sp,
        lineHeight = 18.sp
    ),
    labelMedium = TextStyle(
        fontFamily = VibeStoreMonoFontFamily,
        fontWeight = FontWeight.Medium,
        fontSize = 12.sp,
        lineHeight = 16.sp
    ),
    labelSmall = TextStyle(
        fontFamily = VibeStoreMonoFontFamily,
        fontWeight = FontWeight.Normal,
        fontSize = 11.sp,
        lineHeight = 14.sp,
        letterSpacing = 0.3.sp
    )
)
