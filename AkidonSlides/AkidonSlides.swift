//
//  AkidonSlides.swift
//  AkidonSlides
//

import SwiftUI
import SlideKit

@main
struct AkidonSlides: App {
    @State private var selectedPresentation: SlideType?

    var body: some Scene {
        WindowGroup {
            if let presentation = selectedPresentation {
                PresentationView(slideSize: presentation.slideConfiguration.size) {
                    SlideRouterView(slideIndexController: presentation.slideConfiguration.controller)
                        .background(.white)
                        .foregroundColor(.black)
                }
            } else {
                // ホーム画面
                VStack(spacing: 0) {
                    Text("AkidonSlides")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding()

                    List(SlideType.allCases) { presentation in
                        Button(action: {
                            selectedPresentation = presentation
                        }) {
                            Text(presentation.title)
                                .font(.body)
                                .padding(.vertical, 8)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .frame(minWidth: 500, minHeight: 300)
            }
        }
    }
}
