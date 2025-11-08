plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // ✅ Add this plugin for Firebase
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.flutter_ex07"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.example.flutter_ex07"
        minSdk = 23 // ✅ Minimum SDK required for Firebase
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"

        testInstrumentationRunner = "androidx.test.runner.AndroidJUnitRunner"
    }

    buildTypes {
        release {
            minifyEnabled false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    // ✅ Set NDK version if required by your SDK setup
    ndkVersion = "27.0.12077973"
}

dependencies {
    implementation("androidx.core:core-ktx:1.12.0")
    implementation("androidx.appcompat:appcompat:1.6.1")
    implementation("com.google.android.material:material:1.11.0")
    implementation("androidx.constraintlayout:constraintlayout:2.1.4")

    // ✅ Firebase BoM (manages versions automatically)
    implementation(platform("com.google.firebase:firebase-bom:34.3.0"))

    // ✅ Firebase Core & Firestore
    implementation("com.google.firebase:firebase-analytics")
    implementation("com.google.firebase:firebase-firestore")

    testImplementation("junit:junit:4.13.2")
    androidTestImplementation("androidx.test.ext:junit:1.1.5")
    androidTestImplementation("androidx.test.espresso:espresso-core:3.5.1")
}
