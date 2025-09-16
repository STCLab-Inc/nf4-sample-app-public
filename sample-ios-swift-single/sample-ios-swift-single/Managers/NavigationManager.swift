//
//  NavigationManager.swift
//  sample-ios-swift-single
//

import SwiftUI
import Combine

enum NavigationDestination: Hashable {
    case main
    case basicControl
    case sectionControlSection1
    case sectionControlSection2
    case sectionControlEnd
}

class NavigationManager: ObservableObject {
    static let shared = NavigationManager()
    
    @Published var navigationPath = NavigationPath()
    @Published var isLoading = false
    
    private let appPreferences = AppPreferences.shared
    private let loadingDialogManager = LoadingDialogManager.shared
    
    private init() {
        // Bind loading state
        loadingDialogManager.$isLoading
            .assign(to: &$isLoading)
    }
    
    func navigateWithDelay(to destination: NavigationDestination, customDelay: TimeInterval? = nil) {
        let delay = customDelay ?? appPreferences.getNavigationDelay()
        
        loadingDialogManager.showLoading()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            self.loadingDialogManager.hideLoading()
            self.navigate(to: destination)
        }
    }
    
    func navigate(to destination: NavigationDestination) {
        DispatchQueue.main.async {
            self.navigationPath.append(destination)
        }
    }
    
    func navigateBack() {
        DispatchQueue.main.async {
            if !self.navigationPath.isEmpty {
                self.navigationPath.removeLast()
            }
        }
    }
    
    func navigateToRoot() {
        DispatchQueue.main.async {
            self.navigationPath = NavigationPath()
        }
    }
    
    func navigateBackWithDelay(customDelay: TimeInterval? = nil) {
        let delay = customDelay ?? appPreferences.getNavigationDelay()
        
        loadingDialogManager.showLoading()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            self.loadingDialogManager.hideLoading()
            // 뒤로 슬라이딩 애니메이션과 함께 메인 화면으로 돌아가기
            withAnimation(.easeInOut(duration: 0.3)) {
                self.navigateToRoot()
            }
        }
    }
}
