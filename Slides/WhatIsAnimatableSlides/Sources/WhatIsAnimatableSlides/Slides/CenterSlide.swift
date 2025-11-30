//
//  CenterSlide.swift
//  WhatIsAnimatableSlides
//
//  Created by Akihiro Matsuyama on 2025/05/11.
//

import SwiftUI
import SlideKit

@Slide
public struct CenterSlide<Title> where Title: View {

    let title: () -> Title

    public init(_ text: String) where Title == Text{
        self.title = {
            Text(text)
                .bold()
        }
    }

    public init(_ title: @escaping () -> Title) {
        self.title = title
    }

    public var body: some View {
        title()
            .font(.system(size: 100))
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .multilineTextAlignment(.center)
            .allowsHitTesting(false)
    }
}

#Preview {
    SlidePreview {
        CenterSlide("iPhoneと外部ディスプレイは\n同じデザインを表示していても実際は別のView🧐")
    }
}
