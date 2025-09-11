# Sample Android Single Activity - Navigation Demo

This is a sample Android application demonstrating single activity architecture using Android Navigation Component.

## 📱 About This App

This application showcases different navigation patterns:

- **Basic Control (Function Application)**: Simple linear navigation flow
- **Section Control (Function Application)**: Multi-step navigation flow  
- **Basic Control (Dynamic Application)**: Dynamic navigation flow

## 🏗️ Architecture

- **Single Activity Architecture** with Navigation Component
- **MVVM Pattern** with ViewBinding and DataBinding
- **Dependency Injection** using Dagger Hilt
- **Kotlin Coroutines** for asynchronous operations
- **Material Design 3** UI components

## 📋 Prerequisites

- **Android Studio** Hedgehog (2023.1.1) or newer
- **Android SDK** API 24 (Android 7.0) or higher
- **JDK 17** (recommended) or JDK 11
  - ⚠️ **Note**: JDK 21+ may cause build issues on Windows due to kapt/Hilt compatibility
- **Kotlin** 1.9.0 or higher

## 🚀 Getting Started

### 1. Clone or Download the Project

Download this project and extract it to your desired location.

### 2. Open in Android Studio

1. Open Android Studio
2. Select "Open an Existing Project"
3. Navigate to the project folder and select it
4. Wait for Gradle sync to complete

### 3. Sync Project

If Gradle doesn't sync automatically:
1. Click **File** → **Sync Project with Gradle Files**
2. Wait for the sync to complete

### 4. Build and Run

1. Connect an Android device or start an Android emulator
2. Click the **Run** button (▶️) or press `Ctrl+R` (Windows/Linux) / `Cmd+R` (Mac)
3. Select your target device
4. The app will build and install automatically

## 📂 Project Structure

```
app/
├── src/main/
│   ├── java/com/stclab/sample_android_single_activity/
│   │   ├── SampleApplication.kt          # Application class with Hilt
│   │   ├── ui/
│   │   │   ├── MainActivity.kt           # Single main activity
│   │   │   ├── BaseFragment.kt           # Base fragment class
│   │   │   └── fragments/               # All app fragments
│   │   ├── navigation/
│   │   │   └── NavigationManager.kt     # Navigation handling
│   │   └── utils/                       # Utility classes
│   ├── res/
│   │   ├── layout/                      # XML layout files
│   │   ├── navigation/                  # Navigation graph
│   │   ├── values/                      # Strings, themes, colors
│   │   └── ...
│   └── AndroidManifest.xml
└── build.gradle.kts                     # App-level build configuration
```

## 🎯 Key Features

### Navigation Flows

1. **Main Screen**: Three navigation options
2. **Basic Control Flow**: Simple start → end flow
3. **Section Control Flow**: Multi-step flow (Section 1 → Section 2 → End)
4. **Dynamic Control Flow**: Dynamic navigation example

### Technical Features

- **Fragment-based Navigation** using Navigation Component
- **Smooth Animations** between screens
- **Loading States** with progress indicators
- **Material Design 3** styling
- **Dark/Light Theme** support
- **Responsive UI** for different screen sizes

## 🛠️ Development

### Adding New Features

1. Create new fragments in `ui/fragments/`
2. Add navigation actions in `res/navigation/nav_graph.xml`
3. Update navigation logic in `NavigationManager.kt`

### Dependencies

Key dependencies used in this project:

- **Navigation Component**: `androidx.navigation`
- **Hilt**: `com.google.dagger.hilt.android`
- **Material Design**: `com.google.android.material`
- **ViewBinding & DataBinding**: Built-in Android features
- **Kotlin Coroutines**: `org.jetbrains.kotlinx:kotlinx-coroutines-android`

## 🐛 Troubleshooting

### Common Issues

1. **Gradle Sync Failed**
   - Make sure you have JDK 17 installed
   - Check internet connection for dependency downloads
   - Try **File** → **Invalidate Caches and Restart**

2. **Build Errors**
   - Clean and rebuild: **Build** → **Clean Project** → **Rebuild Project**
   - Check if all required Android SDK components are installed

3. **kapt/Hilt Build Error (Windows)**
   ```
   java.lang.IllegalAccessError: superclass access check failed: 
   class org.jetbrains.kotlin.kapt3.base.javac.KaptJavaCompiler
   ```
   **Solution**: The project includes JVM arguments in `gradle.properties` to fix this. If you still get this error:
   - Make sure you're using **JDK 17** (not JDK 21+)
   - Try **File** → **Invalidate Caches and Restart**
   - Alternative: Use **JDK 11** if JDK 17 still causes issues

4. **Alternative JDK Versions**
   - **Recommended**: JDK 17
   - **Also works**: JDK 11
   - **Avoid**: JDK 21+ (may cause kapt issues on Windows)

5. **App Crashes**
   - Check Logcat for error messages
   - Ensure target device meets minimum SDK requirements (API 24+)

### Getting Help

If you encounter issues:

1. Check the Android Studio **Build** output for detailed error messages
2. Review **Logcat** for runtime errors
3. Ensure all prerequisites are met
4. Try creating a new Android Virtual Device (AVD)

## 📝 License

This is a sample project for demonstration purposes.

## 🤝 Contributing

This is a sample project. Feel free to use it as a reference or starting point for your own projects.

---

**Happy Coding! 🚀** 