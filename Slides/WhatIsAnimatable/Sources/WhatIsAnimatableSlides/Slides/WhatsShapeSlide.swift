//
//  WhatsShapeSlide.swift
//  MySlides
//
//  Created by Akihiro Matsuyama on 2025/05/15.
//

import SwiftUI
import SlideKit

@Slide
public struct WhatsShapeSlide: View {
    let shapeDocURL = URL(string: "https://developer.apple.com/documentation/swiftui/shape")!
    let qiitaURL = URL(string: "https://qiita.com/takehito-koshimizu/items/786dac0741e19552907b")!
    
    var onTaped: Bool = false

    public init() {}
    public var body: some View {
        HeaderSlide("Shapeとは") {
            ZStack {
                HStack {
                    WebView(url: shapeDocURL)
                        
                    VStack {
                        Item("Shape は Animatable 準拠している")
                        Item("つまり、animatableData を 実装すれば...")
                            
                    }
                }
//                Color.clear
//                    .contentShape(Rectangle())
//                    .onTapGesture {
//                        onTaped = true
//                    }
            }
        }
    }
}

#Preview {
    WhatsShapeSlide()
}
