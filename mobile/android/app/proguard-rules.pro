# Keep ML Kit Text Recognition & Barcode Scanner classes
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.vision.** { *; }
-dontwarn com.google.mlkit.**

# Keep gRPC & protobuf classes
-keep class io.grpc.** { *; }
-keep class com.google.protobuf.** { *; }
-dontwarn io.grpc.**

# Keep Flutter Local Notifications receivers & models
-keep class com.dexterous.flutterlocalnotifications.** { *; }
