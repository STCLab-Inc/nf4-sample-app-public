# Sample iOS Swift Single

This is a sample iOS application demonstrating single view architecture using SwiftUI NavigationStack.

## 📱 About This App

This application showcases different navigation patterns:

- **Basic Control**: Simple linear navigation flow with loading states
- **Section Control**: Multi-step navigation flow (Step 1/2 → Step 2/2 → Complete)

## 🏗️ Architecture

- **Single View Architecture** with SwiftUI NavigationStack
- **MVVM Pattern** with ObservableObject and @StateObject
- **Dependency Injection** using Singleton pattern
- **Swift Concurrency** for asynchronous operations and navigation delays
- **SwiftUI Design System** with native iOS components
- **Custom Navigation Manager** for centralized navigation control
- **Loading Dialog Manager** for consistent loading states

## 📋 Prerequisites

- **Xcode** 15.0 or newer
- **iOS** 17.0 or higher
- **Swift** 5.9 or higher
- **macOS** 14.0 or higher (for development)

## 🚀 Getting Started

### 1. Clone or Download the Project

Download this project and extract it to your desired location.

### 2. Open in Xcode

1. Open Xcode
2. Select "Open a project or file"
3. Navigate to the project folder and select `sample-ios-swift-single.xcodeproj`
4. Wait for Xcode to load the project

### 3. Build and Run

1. Connect an iOS device or start an iOS Simulator
2. Click the **Run** button (▶️) or press `Cmd+R`
3. Select your target device
4. The app will build and install automatically

## 📂 Project Structure

```
sample-ios-swift-single/
├── sample-ios-swift-single/
│   ├── SampleIOSSwiftSingleApp.swift              # App entry point
│   ├── ContentView.swift                          # Main content view with navigation
│   ├── Models/
│   │   └── AppPreferences.swift                   # App preferences management
│   ├── Managers/
│   │   ├── NavigationManager.swift                # Centralized navigation handling
│   │   └── LoadingDialogManager.swift             # Loading dialog management
│   ├── Views/                                     # All app views
│   │   ├── MainView.swift                         # Main menu view
│   │   ├── BasicControlView.swift                 # Basic control flow view
│   │   ├── SectionControlSection1View.swift       # Section control step 1
│   │   ├── SectionControlSection2View.swift       # Section control step 2
│   │   ├── SectionControlEndView.swift            # Section control completion
│   │   └── LoadingView.swift                      # Loading dialog view
│   └── Assets.xcassets/                           # App assets and icons
├── sample-ios-swift-singleTests/                  # Unit tests
├── sample-ios-swift-singleUITests/                # UI tests
└── sample-ios-swift-single.xcodeproj/             # Xcode project file
```

## 🎯 Key Features

### Navigation Flows

1. **Main Screen**: Two navigation options
2. **Basic Control Flow**: Simple linear flow (Main → Basic Control → Complete)
3. **Section Control Flow**: Multi-step flow (Main → Section 1 → Section 2 → Complete)

### Technical Features

- **View-based Navigation** using SwiftUI NavigationStack
- **Smooth Slide Animations** between screens (native iOS transitions)
- **Loading States** with custom loading dialog during navigation
- **SwiftUI Design System** with modern iOS UI components
- **Dark/Light Theme** support (automatic with iOS system settings)
- **Centralized Navigation Management** with NavigationManager
- **Configurable Navigation Delays** via AppPreferences
- **Dependency Injection** with Singleton pattern for clean architecture
- **SwiftUI State Management** with @StateObject and ObservableObject
- **Swift Concurrency** for asynchronous navigation operations

## 🛠️ Development

### Implementation Details

#### Navigation Architecture
- **Single View**: `ContentView` hosts all views using `NavigationStack`
- **Navigation Manager**: Centralized navigation control with loading states and delays
- **View Lifecycle**: All views are SwiftUI views with consistent behavior

#### Key Components
- **SampleIOSSwiftSingleApp**: SwiftUI App entry point
- **NavigationManager**: Handles navigation with configurable delays and loading states
- **LoadingDialogManager**: Manages loading dialog display across the app
- **AppPreferences**: Manages app preferences including navigation delays

#### Animation System
- **Native Transitions**: SwiftUI's built-in slide animations for smooth navigation
- **Directional Animations**: Right-to-left for forward navigation, left-to-right for back navigation
- **Consistent Timing**: All animations use the same timing for uniform experience

### Adding New Features

1. Create new views in `Views/`
2. Add navigation destinations in `NavigationDestination` enum
3. Update navigation logic in `NavigationManager.swift`
4. Add corresponding view files in `Views/`

### Dependencies

Key frameworks used in this project:

- **SwiftUI**: `import SwiftUI` - Modern declarative UI framework
- **Foundation**: `import Foundation` - Core system services
- **Combine**: `import Combine` - Reactive programming framework

## 🐛 Troubleshooting

### Common Issues

1. **Build Errors**
   - Make sure you have **Xcode 15.0+** installed
   - Check that your **iOS deployment target** is set to 17.0 or higher
   - Clean and rebuild: **Product** → **Clean Build Folder** → **Build**

2. **Simulator Issues**
   - Ensure iOS Simulator is running iOS 17.0 or higher
   - Try **Device** → **Restart** in Simulator
   - Verify that the correct simulator is selected in Xcode

3. **Navigation Issues**
   - Ensure all views are properly registered in `NavigationDestination` enum
   - Check that `NavigationManager` is properly initialized
   - Verify that `LoadingDialogManager` is working correctly

4. **App Crashes**
   - Check Xcode console for error messages
   - Ensure target device meets minimum iOS requirements (17.0+)
   - Verify that all required permissions are granted

5. **Performance Issues**
   - Use Xcode Instruments to profile the app
   - Check for memory leaks in the navigation stack
   - Optimize SwiftUI view updates

## License

This project is proprietary and confidential. Unauthorized copying of any files in this repository, via any medium, is strictly prohibited.

© 2025 STCLab. All rights reserved.

See the [LICENSE](../LICENSE) file for details.
