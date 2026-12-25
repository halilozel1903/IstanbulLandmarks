import XCTest

final class LandmarkTests: AppTestCase {
    func testOpensALandmarkAndGoesBack() throws {
        waitFor(app.staticTexts["Hagia Sophia"])
        try screenshot("landmarks")

        app.staticTexts["Galata Tower"].tap()
        waitFor(app.maps.firstMatch)
        XCTAssertTrue(app.navigationBars["Galata Tower"].exists)
        sleep(8) // the map tiles come from the network
        try screenshot("landmark")

        app.navigationBars.buttons.element(boundBy: 0).tap()
        waitFor(app.staticTexts["Dolmabahçe Palace"])
    }
}
