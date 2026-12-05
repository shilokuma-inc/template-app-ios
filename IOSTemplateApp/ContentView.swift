//
//  ContentView.swift
//  IOSTemplateApp
//
//  Created by 村石 拓海 on 2024/05/12.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        // 文字を大きくしたときや横向きでも、下の著作権表示まで読めるようにスクロールさせる。
        // 中身は画面の高さ以上にして、収まるときは「Hello, world!」を中央・著作権表示を下に置く
        GeometryReader { proxy in
            ScrollView {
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
                .frame(minHeight: proxy.size.height)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
    }
}

#Preview {
    ContentView()
}
