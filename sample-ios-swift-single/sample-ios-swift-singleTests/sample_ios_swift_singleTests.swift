//
//  SampleIOSSwiftSingleTests.swift
//  sample-ios-swift-singleTests
//

import XCTest
@testable import sample_ios_swift_single

final class SampleIOSSwiftSingleTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testAppPreferences() throws {
        let preferences = AppPreferences.shared
        
        // Test default navigation delay
        let defaultDelay = preferences.getNavigationDelay()
        XCTAssertEqual(defaultDelay, 1.0, "Default navigation delay should be 1.0 seconds")
        
        // Test setting custom delay
        preferences.setNavigationDelay(2.5)
        let customDelay = preferences.getNavigationDelay()
        XCTAssertEqual(customDelay, 2.5, "Custom navigation delay should be 2.5 seconds")
        
        // Reset to default
        preferences.setNavigationDelay(1.0)
    }
    
    func testLoadingDialogManager() throws {
        let loadingManager = LoadingDialogManager.shared
        
        // Test initial state
        XCTAssertFalse(loadingManager.isLoading, "Loading should initially be false")
        
        // Test showing loading
        loadingManager.showLoading()
        XCTAssertTrue(loadingManager.isLoading, "Loading should be true after showing")
        
        // Test hiding loading
        loadingManager.hideLoading()
        XCTAssertFalse(loadingManager.isLoading, "Loading should be false after hiding")
    }
    
    func testNavigationManager() throws {
        let navigationManager = NavigationManager.shared
        
        // Test initial state
        XCTAssertTrue(navigationManager.navigationPath.isEmpty, "Navigation path should initially be empty")
        
        // Test navigation
        navigationManager.navigate(to: .basicControl)
        XCTAssertFalse(navigationManager.navigationPath.isEmpty, "Navigation path should not be empty after navigation")
        
        // Test back navigation
        navigationManager.navigateBack()
        XCTAssertTrue(navigationManager.navigationPath.isEmpty, "Navigation path should be empty after back navigation")
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
            let preferences = AppPreferences.shared
            let _ = preferences.getNavigationDelay()
        }
    }

}