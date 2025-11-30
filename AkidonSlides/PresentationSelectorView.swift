//
//  PresentationSelectorView.swift
//  AkidonSlides
//
//  勉強会選択画面
//

import SwiftUI
import SlideKit

struct PresentationSelectorView: View {
    @Binding var selectedPresentation: SlideType?

    var body: some View {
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

#Preview {
    PresentationSelectorView(selectedPresentation: .constant(nil))
}
