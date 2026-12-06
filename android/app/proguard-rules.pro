# Flutter Engine & Plugin Embedding
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugins.** { *; }
-dontwarn io.flutter.embedding.**

# Preserve @Keep annotated members
-keepclassmembers class * {
    @androidx.annotation.Keep <methods>;
    @androidx.annotation.Keep <fields>;
}

# share_plus & Android FileProvider
-keep class dev.fluttercommunity.plus.share.** { *; }
-keep class androidx.core.content.FileProvider { *; }

# android_file_picker
-keep class com.mr.flutter.plugin.filepicker.** { *; }

# path_provider & SQLite / FFI native hooks
-keep class io.flutter.plugins.pathprovider.** { *; }
-keep class org.sqlite.** { *; }
