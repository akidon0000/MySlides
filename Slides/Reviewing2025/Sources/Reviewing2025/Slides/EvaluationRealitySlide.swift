//
//  EvaluationRealitySlide.swift
//  Reviewing2025
//

import SwiftUI
import SlideKit

@Slide
public struct EvaluationRealitySlide: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 40) {
            Text("評価資料に自信満々に記述")
                .font(.system(size: 60))
                .fontWeight(.bold)
                .padding(.bottom, 20)

            bulletPoint("研修期間中にトップの成績を出し表彰")
            bulletPoint("技術的な調査系タスクを自ら取得")
            bulletPoint("委員会活動や外部への登壇実績")

            Spacer().frame(height: 60)

            Text("しかし、")
                .font(.system(size: 70))
                .fontWeight(.heavy)
            + Text("評価は変わらなかった")
                .font(.system(size: 70))
                .fontWeight(.heavy)
                .foregroundColor(.red)

            Spacer().frame(height: 40)

            Text("👉 会社の利益（採用や売上）への\n   貢献が見えていなかった")
                .font(.system(size: 45))
                .foregroundColor(.gray)
        }
        .padding(80)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }

    private func bulletPoint(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 20) {
            Text("✓")
                .font(.system(size: 45))
                .fontWeight(.bold)
                .foregroundColor(.green)
            Text(text)
                .font(.system(size: 50))
        }
    }
}

#Preview {
    EvaluationRealitySlide()
}
