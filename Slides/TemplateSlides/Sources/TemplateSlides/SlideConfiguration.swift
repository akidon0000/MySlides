//
//  SlideConfiguration.swift
//  TemplateSlides
//

import SwiftUI
import SlideKit

// スライド設定のプロトコル
@MainActor
public protocol SlideConfiguration {
    var title: String { get }
    var subtitle: String { get }
    var date: String { get }
    var size: CGSize { get }
    var slideIndexController: SlideIndexController { get }
}
