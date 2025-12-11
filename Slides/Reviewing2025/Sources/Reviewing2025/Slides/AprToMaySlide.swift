//
//  AprToMaySlide.swift
//  Reviewing2025
//

import SwiftUI
import SlideKit

@Slide
public struct AprToMaySlide: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 35) {
            Text("想像を超えた楽しさと、勘違い")
                .font(.system(size: 70))
                .fontWeight(.heavy)
                .foregroundColor(.accentColor)
                .padding(.bottom, 30)

            bulletPoint("4月、ついに念願のエンジニアとしてキャリアスタート")
            bulletPoint("チーム開発は夢のような環境")
            bulletPoint("モチベーション最高潮、Nagoya.swiftなど外部登壇も積極的に")

            Spacer().frame(height: 40)

            Text("当時の信念:")
                .font(.system(size: 50))
                .fontWeight(.bold)

            Text("「技術コミュニティで活動し、\nコードをたくさん書くことこそが正義」")
                .font(.system(size: 45))
                .fontWeight(.heavy)
                .foregroundColor(.red)
                .padding(.leading, 40)
                .padding(.top, 20)
        }
        .padding(80)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }

    private func bulletPoint(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 20) {
            Text("•")
                .font(.system(size: 50))
                .fontWeight(.bold)
            Text(text)
                .font(.system(size: 50))
        }
    }
}

#Preview {
    AprToMaySlide()
}
