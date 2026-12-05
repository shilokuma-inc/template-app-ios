//
//  CopyrightNoticeView.swift
//  IOSTemplateApp
//

import SwiftUI

/// アプリ内の著作権表示（年と名義、無断で複製などができないことの説明）。
///
/// テンプレートには設定・ライセンスの画面が無いので、ホーム画面の下に置いている。
/// 設定やライセンスの画面を作ったら、そちらへ移す（UI テストの `testCopyrightNoticeIsShown` の行き先も直す）。
/// 表示を消すと、複製されたときに権利を示しにくくなるので消さない
struct CopyrightNoticeView: View {
    var body: some View {
        VStack(spacing: 4) {
            Text(verbatim: AppCopyright.allRightsReserved)
                .font(.footnote)
                .accessibilityIdentifier("app_copyright")

            // swiftlint:disable:next line_length
            Text("The program, artwork, and text of this app are protected by copyright. They may not be copied, modified, or redistributed without permission.")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .accessibilityIdentifier("app_copyright_description")
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    CopyrightNoticeView()
        .padding()
}
