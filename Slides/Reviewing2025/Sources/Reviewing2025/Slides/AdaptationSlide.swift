//
//  AdaptationSlide.swift
//  Reviewing2025
//

import SwiftUI
import SlideKit

@Slide
public struct AdaptationSlide: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 40) {
            Text("たどり着いた答え")
                .font(.system(size: 70))
                .fontWeight(.heavy)
                .foregroundColor(.accentColor)
                .padding(.bottom, 30)

            VStack(alignment: .leading, spacing: 35) {
                Text("お金は")
                    .font(.system(size: 55))
                + Text("「貯める」")
                    .font(.system(size: 55))
                    .strikethrough()
                    .foregroundColor(.gray)
                + Text("ために稼ぐのではなく、")
                    .font(.system(size: 55))

                Text("やりたいことを")
                    .font(.system(size: 55))
                + Text("「やる」")
                    .font(.system(size: 60))
                    .fontWeight(.heavy)
                    .foregroundColor(.green)
                + Text("ために稼ぐ")
                    .font(.system(size: 55))
            }

            Spacer().frame(height: 50)

            Text("選択と集中の重要性")
                .font(.system(size: 55))
                .fontWeight(.heavy)
                .foregroundColor(.blue)

            bulletPoint("Okinawa.swiftへの参加")
            bulletPoint("シンガポールのカンファレンス")
            bulletPoint("「行ってみたい」に従って即断実行")
        }
        .padding(80)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }

    private func bulletPoint(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 20) {
            Text("✈️")
                .font(.system(size: 45))
            Text(text)
                .font(.system(size: 48))
        }
        .padding(.leading, 40)
    }
}

#Preview {
    AdaptationSlide()
}
