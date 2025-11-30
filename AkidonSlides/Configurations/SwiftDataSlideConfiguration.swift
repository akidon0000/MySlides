//
//  SwiftDataSlideConfiguration.swift
//  AkidonSlides
//
//  SwiftDataを使って10万件のデータを読み書きする
//

import SwiftUI
import SlideKit

@MainActor
struct SwiftDataSlideConfiguration {

    let title = "SwiftDataを使って10万件のデータを読み書きする"

    let size: CGSize = SlideSize.standard16_9

    let slideIndexController = SlideIndexController {
//        TitleSlide2()
        // TODO: Add more slides
    }
}
