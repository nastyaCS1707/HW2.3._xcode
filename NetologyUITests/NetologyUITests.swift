//
//  Created by Netology.
//

import XCTest

class NetologyUITests: XCTestCase {

    func testLogin() throws {
        let app = XCUIApplication()
        app.launch()

        let username = "username"

        let loginTextField = app.textFields["login"]
        loginTextField.tap()
        loginTextField.typeText(username)

        let passwordTextField = app.textFields["password"]
        passwordTextField.tap()
        passwordTextField.typeText("123456")

        let loginButton = app.buttons["login"]
        XCTAssertTrue(loginButton.isEnabled)
        loginButton.tap()

        let predicate = NSPredicate(format: "label CONTAINS[c] %@", username)
        let text = app.staticTexts.containing(predicate)
        XCTAssertNotNil(text)

        let fullScreenshot = XCUIScreen.main.screenshot()
        let screenshot = XCTAttachment(screenshot: fullScreenshot)
        screenshot.lifetime = .keepAlways
        add(screenshot)
    }
    func testLoginButtonIsNotActive() throws {
        let app = XCUIApplication()
        app.launch()
        
        let username = "username"
        
        let loginTextField = app.textFields["login"]
        loginTextField.tap()
        loginTextField.typeText(username)
        
        let passwordTextField = app.textFields["password"]
        passwordTextField.tap()
        passwordTextField.typeText("123456")
        
        loginTextField.tap()
        loginTextField.typeText(String(repeating: XCUIKeyboardKey.delete.rawValue, count: 20))
        
        let loginButton = app.buttons["login"]
        XCTAssertFalse (loginButton.isEnabled)
    }
    func testLoginMatch() throws {
        let app = XCUIApplication()
        app.launch()
        
        let username1 = "username"
        let username2 = "somename"
        
        let loginTextField = app.textFields["login"]
        loginTextField.tap()
        loginTextField.typeText(username1)
        
        let passwordTextField = app.textFields["password"]
        passwordTextField.tap()
        passwordTextField.typeText("123456")
        
        let loginButton = app.buttons["login"]
        XCTAssertTrue(loginButton.isEnabled)
        loginButton.tap()
        
        let backButton = app.navigationBars.buttons.firstMatch
        XCTAssertTrue(backButton.waitForExistence(timeout: 5))
        backButton.tap()
        
        loginTextField.tap()
        loginTextField.typeText(username2)
        
        XCTAssertTrue(loginButton.isEnabled)
        loginButton.tap()
        
        let predicate = NSPredicate(format: "label CONTAINS[c] %@", username2)
        let text = app.staticTexts.containing(predicate)
        XCTAssertNotNil(text)
    }
}
