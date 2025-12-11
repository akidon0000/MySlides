//
//  ConclusionSlide.swift
//  Reviewing2025
//

import SwiftUI
import SlideKit

@Slide
public struct ConclusionSlide: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 40) {
            Text("おわりに")
                .font(.system(size: 80))
                .fontWeight(.heavy)
                .foregroundColor(.accentColor)
                .padding(.bottom, 30)

            bulletPoint("「技術力があれば全てうまくいく」という全能感は打ち砕かれた")
            bulletPoint("時間のなさ、評価の難しさ、そして自分の未熟さ")
            bulletPoint("今は「技術を使ってどう価値を出すか」というプロのスタートラインに")

            Spacer().frame(height: 50)

            VStack(alignment: .leading, spacing: 30) {
                Text("「生き急ぎ」と言われたこの1年")
                    .font(.system(size: 50))
                    .fontWeight(.semibold)

                Text("無駄な時間は1秒もありませんでした")
                    .font(.system(size: 52))
                    .fontWeight(.heavy)
                    .foregroundColor(.green)

                Spacer().frame(height: 30)

                Text("2026年は、よりエンジニアリングの解像度を高め、\n誰かの道を照らせるようなアウトプットを")
                    .font(.system(size: 45))
                    .foregroundColor(.blue)
            }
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
                .font(.system(size: 48))
        }
    }
}

#Preview {
    ConclusionSlide()
}
