import java.io.File
import java.io.FileInputStream
import java.util.Properties

val keystoreProperties = Properties().apply {
    val homeProps = File(System.getProperty("user.home"), ".android/keystores/oxwald-release.properties")
    val fallbackProps = rootProject.file("key.properties")
    val targetFile = when {
        homeProps.exists() -> homeProps
        fallbackProps.exists() -> fallbackProps
        else -> null
    }
    if (targetFile != null) {
        FileInputStream(targetFile).use { load(it) }
    }
    val environment = mapOf(
        "storeFile" to System.getenv("FOOD_KEYSTORE_PATH"),
        "storePassword" to System.getenv("FOOD_STORE_PASSWORD"),
        "keyAlias" to System.getenv("FOOD_KEY_ALIAS"),
        "keyPassword" to System.getenv("FOOD_KEY_PASSWORD"),
    )
    environment.forEach { (key, value) ->
        if (!value.isNullOrBlank()) setProperty(key, value)
    }
}

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "ru.oxwald.food"
    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    buildFeatures {
        resValues = true
    }

    lint {
        checkReleaseBuilds = false
        abortOnError = false
    }

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "ru.oxwald.food"
        minSdk = 26
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        resValue("string", "app_name", "OxwaldFood")
    }

    val releaseRequested = gradle.startParameter.taskNames.any {
        it.contains("release", ignoreCase = true)
    }
    val signingKeys = listOf("storeFile", "storePassword", "keyAlias", "keyPassword")
    require(!releaseRequested || signingKeys.all {
        !keystoreProperties.getProperty(it).isNullOrBlank()
    }) {
        "Release requires the shared Oxwald keystore in ~/.android/keystores/oxwald-release.properties"
    }

    signingConfigs {
        create("release") {
            storeFile = file(keystoreProperties.getProperty("storeFile") ?: "missing-release.keystore")
            storePassword = keystoreProperties.getProperty("storePassword")
            keyAlias = keystoreProperties.getProperty("keyAlias")
            keyPassword = keystoreProperties.getProperty("keyPassword")
            enableV1Signing = false
            enableV2Signing = true
            enableV3Signing = true
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = false
            isShrinkResources = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
        debug {
            resValue("string", "app_name", "OxwaldFood Debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
    implementation("androidx.core:core:1.13.1")
    implementation("androidx.credentials:credentials:1.6.0")
    implementation("androidx.credentials:credentials-play-services-auth:1.6.0")
}

flutter {
    source = "../.."
}
