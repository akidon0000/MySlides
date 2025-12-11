//
//  AugToSepSlide.swift
//  Reviewing2025
//

import SwiftUI
import SlideKit

@Slide
public struct AugToSepSlide: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 35) {
            Text("「インプット不足」というブーメラン")
                .font(.system(size: 70))
                .fontWeight(.heavy)
                .foregroundColor(.accentColor)
                .padding(.bottom, 30)

            bulletPoint("iOSDC 2025で2年連続採択")
            bulletPoint("スピーカーディナーで鹿の方🦌に相談")

            Spacer().frame(height: 50)

            VStack(alignment: .leading, spacing: 30) {
                Text("鹿の方の言葉:")
                    .font(.system(size: 50))
                    .fontWeight(.bold)

                Text("「やりたいことが無いのは、\nインプット不足だぞ」")
                    .font(.system(size: 50))
                    .fontWeight(.heavy)
                    .foregroundColor(.orange)
                    .padding(.leading, 40)

                Spacer().frame(height: 30)

                Text("→ これは自分が学生時代、\n  就活に悩む後輩へ言っていた言葉...")
                    .font(.system(size: 45))
                    .foregroundColor(.gray)
                    .italic()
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
                .font(.system(size: 50))
        }
    }
}

#Preview {
    AugToSepSlide()
}
