//
//  JunToJulSlide.swift
//  Reviewing2025
//

import SwiftUI
import SlideKit

@Slide
public struct JunToJulSlide: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 35) {
            Text("突きつけられた現実")
                .font(.system(size: 70))
                .fontWeight(.heavy)
                .foregroundColor(.accentColor)
                .padding(.bottom, 30)

            bulletPoint("WWDC、Swift愛好会で登壇")
            bulletPoint("社内で「プロポーザル推進委員会」を立ち上げ")
            bulletPoint("CTOに直談判するも...")

            Spacer().frame(height: 40)

            VStack(alignment: .leading, spacing: 30) {
                Text("CTOの言葉:")
                    .font(.system(size: 50))
                    .fontWeight(.bold)

                Text("「登壇も結局は採用につながらなければ\n評価も難しい」")
                    .font(.system(size: 50))
                    .fontWeight(.heavy)
                    .foregroundColor(.red)
                    .padding(.leading, 40)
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
    JunToJulSlide()
}
