//
//  AkidonSlides.swift
//  AkidonSlides
//

import SwiftUI
import SlideKit

@main
struct AkidonSlides: App {
    @State private var selectedPresentation: PresentationType?

    var body: some Scene {
        WindowGroup {
            if let presentation = selectedPresentation {
                PresentationContentView(presentation: presentation)
            } else {
                PresentationSelectorView(selectedPresentation: $selectedPresentation)
            }
        }
    }
}

struct PresentationContentView: View {
    let presentation: PresentationType

    var presentationContentView: some View {
        SlideRouterView(slideIndexController: presentation.slideConfiguration.controller)
            .background(.white)
            .foregroundColor(.black)
    }

    var body: some View {
        PresentationView(slideSize: presentation.slideConfiguration.size.size) {
            presentationContentView
        }
    }
}
