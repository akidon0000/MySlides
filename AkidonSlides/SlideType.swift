//
//  SlideType.swift
//  AkidonSlides
//
//  Created by Akihiro Matsuyama on 2025/11/30.
//

import SwiftUI
import SlideKit
import WhatIsAnimatableSlides

enum SlideType: String, CaseIterable, Identifiable {
    case whatIsAnimatable = "Animatableって何者？アニメーションの落とし穴"
    case swiftData = "SwiftDataを使って10万件のデータを読み書きする"

    var id: String { rawValue }

    var title: String { rawValue }

    @MainActor
    var slideConfiguration: (size: CGSize, controller: SlideIndexController) {
        switch self {
        case .whatIsAnimatable:
            let config = WhatIsAnimatableConfiguration()
            return (config.size, config.slideIndexController)
        case .swiftData:
            let config = WhatIsAnimatableConfiguration()
            return (config.size, config.slideIndexController)
        }
    }
}
