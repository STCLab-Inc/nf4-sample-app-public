//
//  ContentView.swift
//  sample-ios-swift-single
//

import SwiftUI

struct ContentView: View {
    @StateObject private var navigationManager = NavigationManager.shared
    @StateObject private var loadingDialogManager = LoadingDialogManager.shared
    
    
    var body: some View {
        NavigationStack(path: $navigationManager.navigationPath) {
            MainView()
                .navigationDestination(for: NavigationDestination.self) { destination in
                    switch destination {
                    case .main:
                        MainView()
                    case .basicControl:
                        BasicControlView()
                    case .sectionControlSection1:
                        SectionControlSection1View()
                    case .sectionControlSection2:
                        SectionControlSection2View()
                    case .sectionControlEnd:
                        SectionControlEndView()
                    }
                }
        }
        .overlay(
            Group {
                if loadingDialogManager.isLoading {
                    Color.black.opacity(0.3)
                        .ignoresSafeArea()
                        .transition(.opacity)
                    
                    LoadingView()
                        .transition(.scale.combined(with: .opacity))
                }
            }
        )
        .animation(.easeInOut(duration: 0.3), value: loadingDialogManager.isLoading)
    }
}

#Preview {
    ContentView()
}
