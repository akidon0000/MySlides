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
    case whatIsAnimatable
    case swiftData

    var id: String { rawValue }

    @MainActor
    var configuration: any SlideConfiguration {
        switch self {
        case .whatIsAnimatable:
            return WhatIsAnimatableConfiguration()
        case .swiftData:
            return WhatIsAnimatableConfiguration() // TODO: SwiftData用のconfigurationを作成
        }
    }

    @MainActor
    var title: String {
        configuration.title
    }

    @MainActor
    var subtitle: String {
        configuration.subtitle
    }

    @MainActor
    var date: String {
        configuration.date
    }

    @MainActor
    var slideConfiguration: (size: CGSize, controller: SlideIndexController) {
        (configuration.size, configuration.slideIndexController)
    }
}
