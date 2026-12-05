//
//  ContentView.swift
//  IOSTemplateApp
//
//  Created by 村石 拓海 on 2024/05/12.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Spacer()

            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")

            Spacer()

            // 著作権表示。設定やライセンスの画面を作ったら、そちらへ移す（消さない。README の「アプリ内の著作権表示」）
            CopyrightNoticeView()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
