//
//  JanToMarchSlide.swift
//  Reviewing2025
//

import SwiftUI
import SlideKit

@Slide
public struct JanToMarchSlide: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 35) {
            Text("フラスコを置き、コードを選んだ理由")
                .font(.system(size: 70))
                .fontWeight(.heavy)
                .foregroundColor(.accentColor)
                .padding(.bottom, 30)

            bulletPoint("徳島大学の大学院で化学を専攻")
            bulletPoint("2月は修士論文の大詰め")
            bulletPoint("個人開発アプリが徳島大学の学生の6割以上が使用")
            bulletPoint("アプリの企業譲渡の話が進行")
            bulletPoint("「早く修論を終わらせて開発したい！」")

            (Text("👉 目の前のユーザーの課題を、")
                .font(.system(size: 45))
                .fontWeight(.semibold)
            + Text("コードで解決する喜び")
                .font(.system(size: 45))
                .fontWeight(.heavy)
                .foregroundColor(.accentColor))
                .padding(.top, 30)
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
    JanToMarchSlide()
}
