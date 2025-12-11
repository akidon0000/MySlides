//
//  SlideType.swift
//  AkidonSlides
//
//  Created by Akihiro Matsuyama on 2025/11/30.
//

import SwiftUI
import SlideKit
import TemplateSlides
import WhatIsAnimatableSlides
import Reviewing2025

enum SlideType: String, CaseIterable, Identifiable {
    case whatIsAnimatable
    case swiftData
    case reviewing2025

    var id: String { rawValue }

    @MainActor
    var configuration: any SlideConfiguration {
        switch self {
        case .whatIsAnimatable:
            return WhatIsAnimatableConfiguration()
        case .swiftData:
            return WhatIsAnimatableConfiguration() // TODO: SwiftData用のconfigurationを作成
        case .reviewing2025:
            return Reviewing2025Configuration()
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
