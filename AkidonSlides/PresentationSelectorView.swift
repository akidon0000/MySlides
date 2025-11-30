//
//  PresentationSelectorView.swift
//  AkidonSlides
//
//  勉強会選択画面
//

import SwiftUI
import SlideKit

enum PresentationType: String, CaseIterable, Identifiable {
    case animatable = "Animatableって何者？アニメーションの落とし穴"
    case swiftData = "SwiftDataを使って10万件のデータを読み書きする"

    var id: String { rawValue }

    var title: String { rawValue }

    @MainActor
    var slideConfiguration: (size: CGSize, controller: SlideIndexController) {
        switch self {
        case .animatable:
            let config = Configuration_250521_Animatable()
            return (config.size, config.slideIndexController)
        case .swiftData:
            let config = SwiftDataSlideConfiguration()
            return (config.size, config.slideIndexController)
        }
    }
}

struct PresentationSelectorView: View {
    @Binding var selectedPresentation: PresentationType?

    var body: some View {
        VStack(spacing: 0) {
            Text("AkidonSlides")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding()

            List(PresentationType.allCases) { presentation in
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

#Preview {
    PresentationSelectorView(selectedPresentation: .constant(nil))
}
