# Sample Android Single Activity

This is a sample Android application demonstrating single activity architecture using Android Navigation Component.

## 📱 About This App

This application showcases different navigation patterns:

- **Basic Control**: Simple linear navigation flow with loading states
- **Section Control**: Multi-step navigation flow (Step 1/2 → Step 2/2 → Complete)

## 🏗️ Architecture

- **Single Activity Architecture** with Navigation Component
- **MVVM Pattern** with ViewBinding
- **Dependency Injection** using Dagger Hilt
- **Kotlin Coroutines** for asynchronous operations and navigation delays
- **Material Design 3** UI components
- **Custom Navigation Manager** for centralized navigation control
- **Loading Dialog Manager** for consistent loading states

## 📋 Prerequisites

- **Android Studio** Iguana (2024.1.1) or newer
- **Android Gradle Plugin** 8.9.1
- **Android SDK** API 24 (Android 7.0) or higher
- **Target SDK** API 34 (Android 14)
- **JDK 17** (required)
  - ⚠️ **Note**: JDK 21+ may cause build issues on Windows due to kapt/Hilt compatibility
- **Kotlin** 1.9.10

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
2. Click the **Run** button (▶️) or press `Shift+F10` (Windows/Linux) / `Cmd+R` (Mac)
3. Select your target device
4. The app will build and install automatically

## 📂 Project Structure

```
app/
├── src/main/
│   ├── java/com/stclab/sample_android_single_activity/
│   │   ├── SampleApplication.kt                    # Application class with Hilt
│   │   ├── ui/
│   │   │   ├── MainActivity.kt                     # Single main activity
│   │   │   ├── BaseFragment.kt                     # Base fragment class
│   │   │   └── fragments/                          # All app fragments
│   │   │       ├── MainFragment.kt                 # Main menu fragment
│   │   │       ├── BasicControlFragment.kt         # Basic control flow fragment
│   │   │       ├── SectionControlSection1Fragment.kt # Section control step 1
│   │   │       ├── SectionControlSection2Fragment.kt # Section control step 2
│   │   │       └── SectionControlEndFragment.kt    # Section control completion
│   │   ├── navigation/
│   │   │   └── NavigationManager.kt               # Centralized navigation handling
│   │   └── utils/                                 # Utility classes
│   │       ├── AppPreferences.kt                  # App preferences management
│   │       └── LoadingDialogManager.kt            # Loading dialog management
│   ├── res/
│   │   ├── layout/                                # XML layout files
│   │   │   ├── activity_main.xml                  # Main activity layout
│   │   │   ├── fragment_main.xml                  # Main fragment layout
│   │   │   ├── fragment_basic_control.xml         # Basic control layout
│   │   │   ├── fragment_section_control_section1.xml # Section 1 layout
│   │   │   ├── fragment_section_control_section2.xml # Section 2 layout
│   │   │   ├── fragment_section_control_end.xml   # Section end layout
│   │   │   └── dialog_loading.xml                 # Loading dialog layout
│   │   ├── navigation/
│   │   │   └── nav_graph.xml                      # Navigation graph
│   │   ├── anim/                                  # Animation resources
│   │   │   ├── slide_in_left.xml                  # Slide in left animation
│   │   │   ├── slide_in_right.xml                 # Slide in right animation
│   │   │   ├── slide_out_left.xml                 # Slide out left animation
│   │   │   └── slide_out_right.xml                # Slide out right animation
│   │   ├── values/                                # Strings, themes, colors
│   │   │   ├── strings.xml                        # String resources
│   │   │   ├── colors.xml                         # Color definitions
│   │   │   └── themes.xml                         # Light theme
│   │   ├── values-night/                          # Dark theme resources
│   │   │   └── themes.xml                         # Dark theme
│   │   └── drawable/                              # Drawable resources
│   │       ├── ic_home_24.xml                     # Home icon
│   │       └── loading_dialog_background.xml      # Loading dialog background
│   └── AndroidManifest.xml
├── build.gradle.kts                               # App-level build configuration
├── proguard-rules.pro                            # ProGuard rules
└── gradle/
    └── libs.versions.toml                        # Version catalog
```

## 🎯 Key Features

### Navigation Flows

1. **Main Screen**: Two navigation options
2. **Basic Control Flow**: Simple linear flow (Main → Basic Control → Complete)
3. **Section Control Flow**: Multi-step flow (Main → Section 1 → Section 2 → Complete)

### Technical Features

- **Fragment-based Navigation** using Navigation Component
- **Smooth Slide Animations** between screens (left/right transitions)
- **Loading States** with custom loading dialog during navigation
- **Material Design 3** styling with modern UI components
- **Dark/Light Theme** support
- **Centralized Navigation Management** with NavigationManager
- **Configurable Navigation Delays** via AppPreferences
- **Dependency Injection** with Hilt for clean architecture
- **ViewBinding** for type-safe view access
- **Kotlin Coroutines** for asynchronous navigation operations

## 🛠️ Development

### Implementation Details

#### Navigation Architecture
- **Single Activity**: `MainActivity` hosts all fragments using `NavHostFragment`
- **Navigation Graph**: Defined in `res/navigation/nav_graph.xml` with slide animations
- **Navigation Manager**: Centralized navigation control with loading states and delays
- **Fragment Lifecycle**: All fragments extend `BaseFragment` for consistent behavior

#### Key Components
- **SampleApplication**: Hilt-enabled Application class
- **NavigationManager**: Handles navigation with configurable delays and loading states
- **LoadingDialogManager**: Manages loading dialog display across the app
- **AppPreferences**: Manages app preferences including navigation delays

#### Animation System
- **Slide Transitions**: Custom slide animations for smooth navigation
- **Directional Animations**: Right-to-left for forward navigation, left-to-right for back navigation
- **Consistent Timing**: All animations use the same timing for uniform experience

### Adding New Features

1. Create new fragments in `ui/fragments/`
2. Add navigation actions in `res/navigation/nav_graph.xml`
3. Update navigation logic in `NavigationManager.kt`
4. Add corresponding layout files in `res/layout/`
5. Update string resources in `res/values/strings.xml`

### Dependencies

Key dependencies used in this project:

- **AndroidX Core**: `androidx.core:core-ktx:1.12.0`
- **AppCompat**: `androidx.appcompat:appcompat:1.6.1`
- **Material Design 3**: `com.google.android.material:material:1.11.0`
- **Constraint Layout**: `androidx.constraintlayout:constraintlayout:2.1.4`
- **Navigation Component**: `androidx.navigation:navigation-fragment-ktx:2.7.5`
- **Navigation UI**: `androidx.navigation:navigation-ui-ktx:2.7.5`
- **Lifecycle ViewModel**: `androidx.lifecycle:lifecycle-viewmodel-ktx:2.7.0`
- **Lifecycle LiveData**: `androidx.lifecycle:lifecycle-livedata-ktx:2.7.0`
- **Kotlin Coroutines**: `org.jetbrains.kotlinx:kotlinx-coroutines-android:1.8.0`
- **Hilt Android**: `com.google.dagger:hilt-android:2.48`
- **Hilt Compiler**: `com.google.dagger:hilt-compiler:2.48`
- **Fragment KTX**: `androidx.fragment:fragment-ktx:1.6.2`
- **JUnit**: `junit:junit:4.13.2` (Testing)
- **Espresso**: `androidx.test.espresso:espresso-core:3.5.1` (Testing)

## 🐛 Troubleshooting

### Common Issues

1. **Gradle Sync Failed**
   - Make sure you have **JDK 17** installed and configured
   - Check internet connection for dependency downloads
   - Try **File** → **Invalidate Caches and Restart**
   - Verify Android SDK API 34 is installed

2. **Build Errors**
   - Clean and rebuild: **Build** → **Clean Project** → **Assemble Project**
   - Check if all required Android SDK components are installed
   - Ensure Android Gradle Plugin 8.9.1 is compatible with your Android Studio version

3. **kapt/Hilt Build Error (Windows)**
   ```
   java.lang.IllegalAccessError: superclass access check failed: 
   class org.jetbrains.kotlin.kapt3.base.javac.KaptJavaCompiler
   ```
   **Solution**: The project includes JVM arguments in `gradle.properties` to fix this. If you still get this error:
   - Make sure you're using **JDK 17** (not JDK 21+)
   - Try **File** → **Invalidate Caches and Restart**
   - Alternative: Use **JDK 11** if JDK 17 still causes issues

4. **JDK Version Requirements**
   - **Required**: JDK 17 (as specified in build.gradle.kts)
   - **Avoid**: JDK 21+ (may cause kapt issues on Windows)
   - **Note**: JDK 11 may work but is not officially supported

5. **Navigation Issues**
   - Ensure all fragments are properly registered in `nav_graph.xml`
   - Check that `NavigationManager` is properly injected with Hilt
   - Verify that `LoadingDialogManager` is working correctly

6. **App Crashes**
   - Check Logcat for error messages
   - Ensure target device meets minimum SDK requirements (API 24+)
   - Verify that all required permissions are granted

## License

This project is proprietary and confidential. Unauthorized copying of any files in this repository, via any medium, is strictly prohibited.

© 2025 STCLab. All rights reserved.

See the [LICENSE](../LICENSE) file for details.

