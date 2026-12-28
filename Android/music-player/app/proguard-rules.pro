# Keep Kotlin coroutine & Android service entry points intact under R8
-keepattributes *Annotation*
-keep class com.vibecoding.musicplayer.playback.PlaybackService { *; }
-keep class com.vibecoding.musicplayer.MainActivity { *; }
