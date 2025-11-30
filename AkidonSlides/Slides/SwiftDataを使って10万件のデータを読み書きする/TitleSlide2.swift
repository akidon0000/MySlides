//
//  TitleSlide2.swift
//  AkidonSlides
//
//  Created by Akihiro Matsuyama on 2025/10/16.
//

import SwiftUI
import SlideKit

@Slide
struct TitleSlide2: View {
    var body: some View {
        VStack(spacing: 30) {
            Text("SwiftDataを使って")
                .font(.system(size: 80))
                .fontWeight(.bold)

            Text("10万件のデータを読み書きする")
                .font(.system(size: 60))
                .fontWeight(.semibold)

            Spacer()
                .frame(height: 50)

            Text("@akidon0000")
                .font(.system(size: 40))
                .foregroundColor(.gray)
        }
    }
}

#Preview {
    TitleSlide2()
}
