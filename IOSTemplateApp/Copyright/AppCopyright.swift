//
//  AppCopyright.swift
//  IOSTemplateApp
//

import Foundation

/// このアプリの著作権表示。画面に出す文字はここ 1 か所にまとめる。
///
/// 年と名義は、リポジトリの `LICENSE` の 1 行目・`AppStore/metadata/shared.json` の `copyright`・
/// README の License 節と同じにする（食い違うと `AppCopyrightTests` が落ちる）。
/// 年は最初にリリースした年で、リリースのたびには変えない。`scripts/rename.sh` がアプリを作った年に揃える。
/// どの画面・テストからも読めるよう、MainActor に閉じ込めない
nonisolated enum AppCopyright {
    /// 著作権表示（© と年、名義）。App Store の著作権の欄と同じ文字。どの言語でも訳さない
    static let notice = "© 2026 Takumi Muraishi"

    /// 権利をすべて留保することまで書いた表示。決まった言い回しなので訳さない
    static let allRightsReserved = "\(notice). All rights reserved."
}
