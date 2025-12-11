//
//  Reviewing2025Configuration.swift
//  Reviewing2025
//
//  2025年の振り返りスライド
//

import SwiftUI
import SlideKit
import TemplateSlides

@MainActor
public struct Reviewing2025Configuration: SlideConfiguration {

    public let date = "2025/12/11"

    public let title = "生き急いでるね - 新卒1年目の振り返り"

    public let subtitle = "化学系院生がiOSエンジニアとして東京で揉まれた365日"

    public let size: CGSize = SlideSize.standard16_9

    public let slideIndexController: SlideIndexController

    public init() {
        self.slideIndexController = SlideIndexController {
            // タイトル
            TitleSlide()

            // 導入
            CenterSlide("「生き急いでるね」")
            IntroductionSlide()

            // 1年間の変化まとめ
            YearSummarySlide()

            // 1月〜3月
            CenterSlide("1月〜3月:\nフラスコを置き、コードを選んだ理由")
            JanToMarchSlide()

            // 4月〜5月
            CenterSlide("4月〜5月:\n想像を超えた楽しさと、勘違い")
            AprToMaySlide()

            // 6月〜7月
            CenterSlide("6月〜7月:\n突きつけられた現実")
            JunToJulSlide()
            EvaluationRealitySlide()

            // 8月〜9月
            CenterSlide("8月〜9月:\n「インプット不足」というブーメラン")
            AugToSepSlide()
            InputLackSlide()

            // 10月〜12月
            CenterSlide("10月〜12月:\n適応、そしてプロフェッショナルへ")
            OctToDecSlide()
            AdaptationSlide()

            // おわりに
            CenterSlide("おわりに")
            ConclusionSlide()
            CenterSlide("Fin.")
        }
    }
}
