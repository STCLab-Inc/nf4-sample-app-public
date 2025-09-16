//
//  AppPreferences.swift
//  sample-ios-swift-single
//

import Foundation

class AppPreferences: ObservableObject {
    static let shared = AppPreferences()
    
    private let userDefaults = UserDefaults.standard
    private let navigationDelayKey = "navigation_delay"
    private let defaultNavigationDelay: TimeInterval = 1.0
    
    private init() {}
    
    func getNavigationDelay() -> TimeInterval {
        let delay = userDefaults.double(forKey: navigationDelayKey)
        return delay > 0 ? delay : defaultNavigationDelay
    }
    
    func setNavigationDelay(_ delay: TimeInterval) {
        userDefaults.set(delay, forKey: navigationDelayKey)
    }
}
