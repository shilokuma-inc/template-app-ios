//
//  IOSTemplateAppUITests.swift
//  IOSTemplateAppUITests
//
//  Created by 村石 拓海 on 2024/05/12.
//

import XCTest

final class IOSTemplateAppUITests: XCTestCase {
    override func setUpWithError() throws {
        // UI テストでは失敗した時点で即座に止める
        continueAfterFailure = false
    }

    @MainActor
    func testLaunchShowsContentView() throws {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.staticTexts["Hello, world!"].waitForExistence(timeout: 5))
    }

    /// アプリ内の著作権表示が出ていることを確かめる。
    /// 設定やライセンスの画面へ移したら、その画面を開いてから確かめるように直す（年と名義の中身は Unit テストの AppCopyrightTests で確かめる）
    @MainActor
    func testCopyrightNoticeIsShown() throws {
        let app = XCUIApplication()
        app.launch()

        let notice = app.staticTexts["app_copyright"]
        XCTAssertTrue(notice.waitForExistence(timeout: 5))
        XCTAssertTrue(notice.label.hasPrefix("© "), "著作権表示は © から始める: \(notice.label)")
        XCTAssertTrue(notice.label.hasSuffix(". All rights reserved."), "著作権表示に All rights reserved. を付ける: \(notice.label)")
        XCTAssertTrue(app.staticTexts["app_copyright_description"].exists)
    }
}
