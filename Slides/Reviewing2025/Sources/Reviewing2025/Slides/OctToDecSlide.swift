//
//  OctToDecSlide.swift
//  Reviewing2025
//

import SwiftUI
import SlideKit

@Slide
public struct OctToDecSlide: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 35) {
            Text("適応、そしてプロフェッショナルへ")
                .font(.system(size: 70))
                .fontWeight(.heavy)
                .foregroundColor(.accentColor)
                .padding(.bottom, 30)

            Text("直面した課題:")
                .font(.system(size: 50))
                .fontWeight(.bold)

            bulletPoint("社内外5つの勉強会オーナーでキャパオーバー")
            bulletPoint("やりたいこと vs やるべきことの乖離")
            bulletPoint("副業開始で限られた時間")

            Spacer().frame(height: 50)

            Text("「なぜ仕事をするのか？」")
                .font(.system(size: 55))
                .fontWeight(.heavy)
                .foregroundColor(.gray)
                .italic()
        }
        .padding(80)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }

    private func bulletPoint(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 20) {
            Text("📌")
                .font(.system(size: 45))
            Text(text)
                .font(.system(size: 50))
        }
        .padding(.leading, 40)
    }
}

#Preview {
    OctToDecSlide()
}
