//
//  WhatIsAnimatableConfiguration.swift
//  WhatIsAnimatableSlides
//
//  250521_animatable (Animatableって何者？アニメーションの落とし穴)
//

import SwiftUI
import SlideKit
import TemplateSlides

// スライド設定のプロトコル
@MainActor
public protocol SlideConfiguration {
    var title: String { get }
    var subtitle: String { get }
    var date: String { get }
    var size: CGSize { get }
    var slideIndexController: SlideIndexController { get }
}

@MainActor
public struct WhatIsAnimatableConfiguration: SlideConfiguration {

    public let date = "2025/05/23"

    public let title = "Animatableって何者？アニメーションの落とし穴"
    
    public let subtitle = "Mobile勉強会 #20 ウォンテッドリー × チームラボ × Sansan"

    public let size: CGSize = SlideSize.standard16_9

    public let slideIndexController: SlideIndexController

    public init() {
        self.slideIndexController = SlideIndexController {
            TitleSlide()
            SelfIntroSlide()
            CenterSlide("今回はSwiftUIのアニメーションについて")
            DenaEventSlide()
            DenaEventContentsSlide(isActive: false, isAnimatable: false)
            CenterSlide("0 → 100 が 浮き上がるような \n アニメーション になる😭")
            FailMethodSlide()
            WhatsAnimatableSlide()
            SuccessMethodSlide()
            CenterSlide("上手くいった👏")
            DenaEventContentsSlide(isActive: true, isAnimatable: true)
            CenterSlide("Pathを使ったアニメーションの時は\nどうなるの🤔")
            PathSlide()
            WhatsShapeSlide()
            ShapeSuccessSlide()
            CenterSlide("Shapeを他にも使うと")
            GeocentrismSlide()
            CenterSlide("あなたも、これで快適なSwiftUIライフを")
            CenterSlide("Fin.")
        }
    }
}
