//
//  InputLackSlide.swift
//  Reviewing2025
//

import SwiftUI
import SlideKit

@Slide
public struct InputLackSlide: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 40) {
            Text("そして選んだテーマ: ローカルDB")
                .font(.system(size: 60))
                .fontWeight(.heavy)
                .foregroundColor(.accentColor)
                .padding(.bottom, 30)

            Text("理由:")
                .font(.system(size: 50))
                .fontWeight(.bold)

            bulletPoint("業務上の課題だった")
            bulletPoint("AI時代に対する焦り")
            bulletPoint("非情報系出身という焦り")

            Spacer().frame(height: 40)

            VStack(alignment: .leading, spacing: 25) {
                Text("「データ」「データベース」の知識は")
                    .font(.system(size: 50))
                + Text("普遍的な資産")
                    .font(.system(size: 50))
                    .fontWeight(.heavy)
                    .foregroundColor(.accentColor)

                Text("自分の技術追求が、\nユーザー体験を劇的に良くする")
                    .font(.system(size: 48))
                    .foregroundColor(.blue)
            }
        }
        .padding(80)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }

    private func bulletPoint(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 20) {
            Text("→")
                .font(.system(size: 50))
                .fontWeight(.bold)
                .foregroundColor(.orange)
            Text(text)
                .font(.system(size: 50))
        }
        .padding(.leading, 40)
    }
}

#Preview {
    InputLackSlide()
}
