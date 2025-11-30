//
//  250521_AnimatableConfiguration.swift
//  AkidonSlides
//
//  250521_animatable (Animatableって何者？アニメーションの落とし穴)
//

import SwiftUI
import SlideKit
import WhatIsAnimatableSlides

@MainActor
struct Configuration_250521_Animatable {

    let title = "Animatableって何者？アニメーションの落とし穴"

    let size: CGSize = SlideSize.standard16_9

    let slideIndexController = SlideIndexController {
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
