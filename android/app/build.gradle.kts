import java.util.Properties

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
    // END: FlutterFire Configuration
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// The upload key lives outside git. android/key.properties is gitignored; if
// it is present the release build is signed for Play, otherwise it falls back
// to the debug key so `flutter run --release` still works on a machine that
// has never been set up to ship.
val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties()
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(keystorePropertiesFile.inputStream())
}

android {
    namespace = "com.sobra.app.sobra_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.sobra.app.sobra_app"
        // google_mobile_ads 9.x requires Android API 24 or newer.
        minSdk = 24
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        testInstrumentationRunner = "androidx.test.runner.AndroidJUnitRunner"
        // Enables the Meta privacy gate in release only; SDK auto-start is always off.
        manifestPlaceholders["metaAppEventsEnabled"] = "false"
    }

    signingConfigs {
        if (keystorePropertiesFile.exists()) {
            create("release") {
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
                storeFile = file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig =
                if (keystorePropertiesFile.exists()) {
                    signingConfigs.getByName("release")
                } else {
                    signingConfigs.getByName("debug")
                }
            manifestPlaceholders["metaAppEventsEnabled"] = "true"
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Decode UMP's applicable GPP sections using the IAB's official codec.
    implementation("com.iabgpp:iabgpp-encoder:4.0.0")
    // Same SDK versions as the Flutter mediation plugins; needed for their privacy APIs.
    implementation("com.unity3d.ads:unity-ads:4.20.1")
    implementation("com.vungle:vungle-ads:7.7.9")
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
    testImplementation("junit:junit:4.13.2")
    androidTestImplementation("androidx.test.ext:junit:1.3.0")
    androidTestImplementation("androidx.test:runner:1.7.0")
    // Install and open events for Meta app-install campaigns. Core only: no
    // Facebook Login or sharing. The SDK initializes itself from the manifest
    // and reads the Play Install Referrer after MetaPrivacy permits initialization.
    implementation("com.facebook.android:facebook-core:18.3.0")
}
