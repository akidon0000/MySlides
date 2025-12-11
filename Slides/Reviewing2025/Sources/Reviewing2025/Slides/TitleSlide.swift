//
//  TitleSlide.swift
//  Reviewing2025
//

import SlideKit
import SwiftUI

@Slide
public struct TitleSlide: View {
    public init() {}
    public var body: some View {

        VStack(alignment: .leading, spacing: 50) {
            titleText
        }
        .padding(.leading, 80)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .overlay {
            HStack(alignment: .center) {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 150, height: 150)
                    .clipShape(Circle())
                    .scaledToFit()
                    .foregroundColor(.accentColor)
                    .padding(30)

                Text("@akidon0000")
                    .fontWeight(.semibold)
                    .font(.system(size: 60))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
            .padding(.bottom, 40)

            VStack(alignment: .trailing) {
                Text("2025/12/11")
                    .fontWeight(.semibold)
                    .font(.system(size: 40))
                Text("化学系院生がiOSエンジニアとして東京で揉まれた365日")
                    .fontWeight(.semibold)
                    .font(.system(size: 30))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
            .padding(.top, 40)
            .padding(.trailing, 40)
        }
    }

    var titleText: Text {
        Text("「生き急いでるね」\n")
            .font(.system(size: 100))
            .fontWeight(.heavy)
        + Text("新卒1年目の振り返り")
            .font(.system(size: 80))
            .fontWeight(.heavy)
            .foregroundColor(.accentColor)
    }
}

#Preview {
    TitleSlide()
}
