import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// The Play upload key, kept out of the repo in android/key.properties (see
// scripts/play-bundle.sh). Only a build asked for with -PplayUpload=true uses
// it: every APK, including the sideloaded ones from scripts/release.sh, stays
// on the committed debug key, because an install signed by one key can never
// be updated by a build signed with another (and for a launcher that means
// uninstalling it first).
val keyProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}
val playUpload = project.findProperty("playUpload") == "true"
if (playUpload && keyProperties.isEmpty) {
    throw GradleException(
        "-PplayUpload=true needs android/key.properties; see scripts/play-bundle.sh"
    )
}

android {
    namespace = "com.rolidecks.rolidecks"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.rolidecks.rolidecks"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        // The Mind One runs Android 15. 26 is the floor for the adaptive-icon
        // rasterising and category APIs the tile grid uses.
        minSdk = 26
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        // Debug builds need a stable signing identity across machines and
        // CI runs — without this, AGP falls back to an implicit
        // ~/.android/debug.keystore that's freshly (and differently)
        // auto-generated on every fresh environment (like a GitHub Actions
        // runner), so each CI-built APK ends up signed with a different key
        // and can't be installed as an update over the last one. That matters
        // more than usual for a launcher: replacing the home app means
        // uninstalling it first, which drops you back on the stock launcher.
        // This keystore is debug-only — never used for release signing.
        getByName("debug") {
            storeFile = file("debug.keystore")
            storePassword = "android"
            keyAlias = "androiddebugkey"
            keyPassword = "android"
        }
        if (playUpload) {
            create("upload") {
                storeFile = file(keyProperties.getProperty("storeFile"))
                storePassword = keyProperties.getProperty("storePassword")
                keyAlias = keyProperties.getProperty("keyAlias")
                keyPassword = keyProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName(if (playUpload) "upload" else "debug")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
