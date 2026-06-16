import XCTest
@testable import ChinApex

final class SmokeTests: XCTestCase {
    /// P0 冒烟：主题与外观偏好可用，工程能构建与链接。
    func testAppearanceDefaults() {
        XCTAssertEqual(AppearancePreference.allCases.count, 3)
        XCTAssertNil(AppearancePreference.system.colorScheme)
    }
}
