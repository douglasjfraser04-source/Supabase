import XCTest
@testable import SocialConnectCore

final class ValidationTests: XCTestCase {
    func testValidUsername() {
        XCTAssertNil(Validation.usernameError("jane_doe1"))
    }

    func testInvalidUsernameTooShort() {
        XCTAssertNotNil(Validation.usernameError("ab"))
    }

    func testInvalidUsernameUppercase() {
        XCTAssertNotNil(Validation.usernameError("Jane"))
    }

    func testInvalidUsernameStartsWithDigit() {
        XCTAssertNotNil(Validation.usernameError("1jane"))
    }

    func testPostContentEmpty() {
        XCTAssertNotNil(Validation.postContentError("   "))
    }

    func testPostContentTooLong() {
        XCTAssertNotNil(Validation.postContentError(String(repeating: "a", count: 501)))
    }

    func testCommentValid() {
        XCTAssertNil(Validation.commentError("Hello!"))
    }
}
