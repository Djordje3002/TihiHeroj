import XCTest

final class FlowUITests: XCTestCase {
    @MainActor
    func testAnonymousTransitionAndReset() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launch()
        let next = app.buttons["nextStep"]
        let identity = app.switches["anonymousSwitch"].firstMatch
        let channel = app.switches["followUpSwitch"].firstMatch
        let contact = app.descendants(matching: .any)["reviewContact"].firstMatch
        let reporter = app.descendants(matching: .any)["reviewReporter"].firstMatch
        XCTAssertTrue(identity.waitForExistence(timeout: 8))
        identity.coordinate(withNormalizedOffset: CGVector(dx: 0.91, dy: 0.5)).tap()
        XCTAssertTrue(channel.waitForExistence(timeout: 3))
        channel.coordinate(withNormalizedOffset: CGVector(dx: 0.91, dy: 0.5)).tap()
        next.tap()
        next.tap()
        XCTAssertTrue(contact.waitForExistence(timeout: 3))
        XCTAssertTrue(contact.label.contains("demo@example.org") || contact.value as? String == "demo@example.org")
        app.buttons["Back"].tap()
        app.buttons["Back"].tap()
        identity.coordinate(withNormalizedOffset: CGVector(dx: 0.91, dy: 0.5)).tap()
        next.tap()
        next.tap()
        XCTAssertTrue(reporter.waitForExistence(timeout: 3))
        XCTAssertTrue(reporter.label.contains("Anonymous") || reporter.value as? String == "Anonymous")
        XCTAssertTrue(contact.label.contains("None") || contact.value as? String == "None")
        XCTAssertFalse(app.staticTexts["demo@example.org"].exists)
        next.tap()
        XCTAssertTrue(identity.waitForExistence(timeout: 3))
        XCTAssertFalse(app.staticTexts["demo@example.org"].exists)
    }
}
