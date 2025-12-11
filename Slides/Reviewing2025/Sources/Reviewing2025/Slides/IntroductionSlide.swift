//
//  IntroductionSlide.swift
//  Reviewing2025
//

import SwiftUI
import SlideKit

@Slide
public struct IntroductionSlide: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 40) {
            Text("社会人1年目、この言葉を何度言われたか分かりません")
                .font(.system(size: 50))
                .fontWeight(.semibold)

            Text("自分でもそう思います")
                .font(.system(size: 50))
                .fontWeight(.semibold)

            Text("とにかく走り、壁にぶつかり、転んではまた走り出した")
                .font(.system(size: 50))
                .fontWeight(.semibold)

            Text("嵐のような1年でした")
                .font(.system(size: 50))
                .fontWeight(.heavy)
                .foregroundColor(.accentColor)
        }
        .padding(80)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
}

#Preview {
    IntroductionSlide()
}
