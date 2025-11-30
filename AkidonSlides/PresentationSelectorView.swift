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
    var slideConfiguration: (size: SlideSize, controller: SlideIndexController) {
        switch self {
        case .animatable:
            let config = AnimatableSlideConfiguration()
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
        VStack(spacing: 30) {
            Text("勉強会を選択してください")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 50)

            VStack(spacing: 20) {
                ForEach(PresentationType.allCases) { presentation in
                    Button(action: {
                        selectedPresentation = presentation
                    }) {
                        VStack(alignment: .leading, spacing: 10) {
                            Text(presentation.title)
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(.primary)
                                .multilineTextAlignment(.leading)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(20)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.blue.opacity(0.1))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.blue, lineWidth: 2)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 50)

            Spacer()
        }
        .frame(minWidth: 600, minHeight: 400)
        .background(Color(NSColor.windowBackgroundColor))
    }
}

#Preview {
    PresentationSelectorView(selectedPresentation: .constant(nil))
}
