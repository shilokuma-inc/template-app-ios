//
//  AppCopyrightTests.swift
//  IOSTemplateAppTests
//

import Foundation
@testable import IOSTemplateApp
import Testing

/// アプリ内の著作権表示と、リポジトリの著作権表示（LICENSE・App Store の掲載情報・README）の年と名義が揃っていることを確かめる
struct AppCopyrightTests {
    /// リポジトリの直下（このファイルの 2 つ上）
    nonisolated private static let repository = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent()
        .deletingLastPathComponent()

    /// テストのソースを読めるか。ビルド済みのテストだけを実機で流すときなど、ソースの無い環境では確かめない。
    /// LICENSE の有無で決めると、LICENSE を消したときに検査ごと飛んでしまうので、このファイル自身の有無で決める
    nonisolated private static let canReadRepository = FileManager.default.fileExists(atPath: #filePath)

    private static func read(_ path: String) throws -> String {
        try String(contentsOf: repository.appendingPathComponent(path), encoding: .utf8)
    }

    /// App Store の著作権の欄（`AppStore/metadata/shared.json` の `copyright`）と同じ文字にする
    @Test(.enabled(if: canReadRepository, "リポジトリのファイルを読めない環境では確かめない"))
    func noticeMatchesAppStoreMetadata() throws {
        let data = Data(try Self.read("AppStore/metadata/shared.json").utf8)
        let metadata = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
        #expect(
            metadata["copyright"] as? String == AppCopyright.notice,
            "AppStore/metadata/shared.json の copyright を AppCopyright.notice と同じにする"
        )
    }

    /// `LICENSE` の 1 行目（`Copyright (c) <年> <名義>. All rights reserved.`）と年・名義を揃える
    @Test(.enabled(if: canReadRepository, "リポジトリのファイルを読めない環境では確かめない"))
    func noticeMatchesLicense() throws {
        let firstLine = try #require(try Self.read("LICENSE").split(whereSeparator: \.isNewline).first)
        try #require(AppCopyright.notice.hasPrefix("© "), "AppCopyright.notice は「© <年> <名義>」の形にする")
        let yearAndHolder = AppCopyright.notice.dropFirst(2)
        #expect(
            String(firstLine) == "Copyright (c) \(yearAndHolder). All rights reserved.",
            "LICENSE の 1 行目の年と名義を AppCopyright.notice と同じにする"
        )
    }

    /// README の License 節にも同じ表示を書く
    @Test(.enabled(if: canReadRepository, "リポジトリのファイルを読めない環境では確かめない"))
    func noticeMatchesReadme() throws {
        let readme = try Self.read("README.md")
        let license = try #require(
            readme.components(separatedBy: "\n## License\n").dropFirst().first,
            "README.md に License 節（## License）を置く"
        )
        #expect(
            license.contains(AppCopyright.allRightsReserved),
            "README の License 節に「\(AppCopyright.allRightsReserved)」を書く"
        )
    }

    /// 「© <4 桁の年> <名義>」の形にする（scripts/rename.sh が年を置き換えられる形）
    @Test
    func noticeHasYearAndHolder() {
        let parts = AppCopyright.notice.split(separator: " ", maxSplits: 2)
        #expect(parts.count == 3, "AppCopyright.notice は「© <年> <名義>」の形にする")
        #expect(parts.first == "©")
        #expect(parts.dropFirst().first.map { $0.count == 4 && Int($0) != nil } == true, "年は 4 桁の数字にする")
        #expect(AppCopyright.allRightsReserved == "\(AppCopyright.notice). All rights reserved.")
    }
}
