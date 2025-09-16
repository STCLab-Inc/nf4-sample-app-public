//
//  LoadingDialogManager.swift
//  sample-ios-swift-single
//

import SwiftUI

class LoadingDialogManager: ObservableObject {
    static let shared = LoadingDialogManager()
    
    @Published var isLoading = false
    
    private init() {}
    
    func showLoading() {
        DispatchQueue.main.async {
            self.isLoading = true
        }
    }
    
    func hideLoading() {
        DispatchQueue.main.async {
            self.isLoading = false
        }
    }
}
