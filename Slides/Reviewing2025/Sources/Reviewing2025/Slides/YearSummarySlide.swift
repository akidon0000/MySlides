//
//  YearSummarySlide.swift
//  Reviewing2025
//

import SwiftUI
import SlideKit

@Slide
public struct YearSummarySlide: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 30) {
            Text("1年間の変化まとめ")
                .font(.system(size: 80))
                .fontWeight(.heavy)
                .foregroundColor(.accentColor)
                .padding(.bottom, 40)

            timelineItem(period: "1月〜3月", description: "何も知らない学生（最後の自由）")
            timelineItem(period: "4月〜5月", description: "エンジニアリングへの熱狂（全能感）")
            timelineItem(period: "6月〜7月", description: "評価の壁と、消失した目標（迷走）")
            timelineItem(period: "8月〜9月", description: "先人の言葉による再起（行動）")
            timelineItem(period: "10月〜11月", description: "組織人としての適応（プロ意識）")
        }
        .padding(80)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }

    private func timelineItem(period: String, description: String) -> some View {
        HStack(spacing: 40) {
            Text(period)
                .font(.system(size: 50))
                .fontWeight(.bold)
                .frame(width: 400, alignment: .leading)

            Circle()
                .fill(Color.accentColor)
                .frame(width: 20, height: 20)

            Text(description)
                .font(.system(size: 45))
        }
    }
}

#Preview {
    YearSummarySlide()
}
