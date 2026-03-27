#############################################
# 🔰 Flutter Core
#############################################
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

#############################################
# 🔰 Kotlin / Coroutines
#############################################
-keep class kotlin.** { *; }
-dontwarn kotlin.**

#############################################
# 🔰 AndroidX / Jetpack
#############################################
-keep class androidx.** { *; }
-dontwarn androidx.**

#############################################
# 🔰 Firebase (Analytics, Crashlytics, FCM)
#############################################
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Crashlytics (important)
-keepattributes SourceFile,LineNumberTable

#############################################
# 🔰 Google ML Kit (Face + Text Recognition)
#############################################
-keep class com.google.mlkit.** { *; }
-dontwarn com.google.mlkit.**

#############################################
# 🔰 Camera / Image Processing
#############################################
-keep class androidx.camera.** { *; }
-dontwarn androidx.camera.**

#############################################
# 🔰 Google Maps / Location
#############################################
-keep class com.google.android.gms.maps.** { *; }
-keep class com.google.android.gms.location.** { *; }
-dontwarn com.google.android.gms.**

#############################################
# 🔰 Networking (Dio / OkHttp / HTTP)
#############################################
-keep class okhttp3.** { *; }
-keep class okio.** { *; }
-dontwarn okhttp3.**
-dontwarn okio.**

#############################################
# 🔰 Hive (Local DB)
#############################################
-keep class hive.** { *; }
-keep class io.flutter.plugins.hive.** { *; }

#############################################
# 🔰 Encryption
#############################################
-keep class javax.crypto.** { *; }
-dontwarn javax.crypto.**

#############################################
# 🔰 Stripe Payment
#############################################
-keep class com.stripe.** { *; }
-dontwarn com.stripe.**

#############################################
# 🔰 WebView
#############################################
-keep class android.webkit.** { *; }
-dontwarn android.webkit.**

#############################################
# 🔰 PDF / Viewer / Syncfusion
#############################################
-keep class com.syncfusion.** { *; }
-dontwarn com.syncfusion.**

#############################################
# 🔰 Video Player
#############################################
-keep class com.google.android.exoplayer2.** { *; }
-dontwarn com.google.android.exoplayer2.**

#############################################
# 🔰 QR / Barcode / Scanner
#############################################
-keep class com.google.zxing.** { *; }
-dontwarn com.google.zxing.**

#############################################
# 🔰 Local Auth (Biometric)
#############################################
-keep class androidx.biometric.** { *; }
-dontwarn androidx.biometric.**

#############################################
# 🔰 Keep your app models (IMPORTANT)
#############################################
-keep class com.staxnode.edokani.** { *; }

#############################################
