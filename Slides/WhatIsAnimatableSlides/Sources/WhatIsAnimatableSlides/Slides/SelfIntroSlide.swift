//
//  Selfintroduction.swift
//  MySlides
//
//  Created by Akihiro Matsuyama on 2025/05/11.
//

import SwiftUI
import SlideKit

@Slide
public struct SelfIntroSlide: View {

    public init() {}
    public var body: some View {
        HeaderSlide("自己紹介") {
            item(name: "会社", content: "Sansan株式会社")
            item(name: "所属", content: "25卒 新卒モバイルエンジニア")
            item(name: "名前", content: "akidon0000")
            item(name: "SNS", content: "@akidon0000")
            item(name: "最近の出来事", content: "ボルダリングにハマりました")
        }
        .overlay {
            HStack {
                Spacer()
                .frame(maxWidth: .infinity)
                
                Spacer()
                    .frame(maxWidth: 300)
                
                VStack {
                    Image("akidon0000", bundle: .module)
                        .resizable()
                        .frame(width: 400, height: 400)
                        .clipShape(Circle())
                        .scaledToFit()
                        .overlay(
                            Circle()
                                .stroke(Color.blue, lineWidth: 5)
                        )
                        .padding(10)

                    Image("bouldering", bundle: .module)
                        .resizable()
                        .scaledToFit()
                        .padding(10)
                }
                .frame(maxWidth: .infinity)


            }
            .padding(.trailing, 50)
        }
    }
    
    private func item(name: String, content: String) -> some View {
        HStack(spacing: 32) {
            Text(name)
                .fontWeight(.bold)
            Capsule()
                .foregroundColor(.accentColor)
                .frame(width: 20, height: 10)
            Text(content)
        }
        .fixedSize()
    }
}

#Preview {
    SelfIntroSlide()
}
