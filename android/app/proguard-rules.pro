# Flutter and the plugins ship their own rules. Add a rule here only when a
# release build reports a missing class or fails at runtime without it.

# Readable crash reports.
-keepattributes SourceFile,LineNumberTable

# Flutter refers to Play Core for deferred components, which this app does not use.
-dontwarn com.google.android.play.core.**
