//
//  SampleIOSSwiftSingleUITests.swift
//  sample-ios-swift-singleUITests
//

import XCTest

final class SampleIOSSwiftSingleUITests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it's important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    @MainActor
    func testMainViewElements() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()

        // Test that main view elements are present
        XCTAssertTrue(app.staticTexts["Sample iOS Swift Single"].exists, "Main title should be visible")
        XCTAssertTrue(app.staticTexts["Basic Control (Code-based Integration)"].exists, "Basic control button should be visible")
        XCTAssertTrue(app.staticTexts["Section Control (Code-based Integration)"].exists, "Section control button should be visible")
    }
    
    @MainActor
    func testBasicControlFlow() throws {
        let app = XCUIApplication()
        app.launch()
        
        // Tap Basic Control button
        app.staticTexts["Basic Control (Code-based Integration)"].tap()
        
        // Wait for navigation and verify we're on Basic Control view
        let basicControlTitle = app.staticTexts["Basic Control (Code-based Integration) Complete"]
        XCTAssertTrue(basicControlTitle.waitForExistence(timeout: 3), "Should navigate to Basic Control view")
        
        // Test back to main button
        app.buttons["Back to Main"].tap()
        
        // Verify we're back on main view
        let mainTitle = app.staticTexts["Sample iOS Swift Single"]
        XCTAssertTrue(mainTitle.waitForExistence(timeout: 3), "Should navigate back to main view")
    }
    
    @MainActor
    func testSectionControlFlow() throws {
        let app = XCUIApplication()
        app.launch()
        
        // Tap Section Control button
        app.staticTexts["Section Control (Code-based Integration)"].tap()
        
        // Wait for navigation and verify we're on Section 1 view
        let section1Title = app.staticTexts["Section Control (Code-based Integration) Step 1/2"]
        XCTAssertTrue(section1Title.waitForExistence(timeout: 3), "Should navigate to Section 1 view")
        
        // Go to Section 2
        app.buttons["Go to Step 2/2"].tap()
        
        // Verify we're on Section 2 view
        let section2Title = app.staticTexts["Section Control (Code-based Integration) Step 2/2"]
        XCTAssertTrue(section2Title.waitForExistence(timeout: 3), "Should navigate to Section 2 view")
        
        // Go to End view
        app.buttons["Go to Completion Page"].tap()
        
        // Verify we're on End view
        let endTitle = app.staticTexts["Section Control (Code-based Integration) Complete"]
        XCTAssertTrue(endTitle.waitForExistence(timeout: 3), "Should navigate to End view")
        
        // Go back to main
        app.buttons["Back to Main"].tap()
        
        // Verify we're back on main view
        let mainTitle = app.staticTexts["Sample iOS Swift Single"]
        XCTAssertTrue(mainTitle.waitForExistence(timeout: 3), "Should navigate back to main view")
    }

    @MainActor
    func testLaunchPerformance() throws {
        if #available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 7.0, *) {
            // This measures how long it takes to launch your application.
            measure(metrics: [XCTApplicationLaunchMetric()]) {
                XCUIApplication().launch()
            }
        }
    }
}