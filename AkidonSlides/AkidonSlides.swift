//
//  AkidonSlides.swift
//  AkidonSlides
//

import SwiftUI
import SlideKit

#if os(iOS)
import UIKit

// シェイクジェスチャーを検出するための通知
extension UIDevice {
    static let deviceDidShakeNotification = Notification.Name(rawValue: "deviceDidShakeNotification")
}

// シェイクジェスチャーを検出するためのカスタムWindow
extension UIWindow {
    open override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if motion == .motionShake {
            NotificationCenter.default.post(name: UIDevice.deviceDidShakeNotification, object: nil)
        }
    }
}
#endif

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
                #if os(iOS)
                .onReceive(NotificationCenter.default.publisher(for: UIDevice.deviceDidShakeNotification)) { _ in
                    selectedPresentation = nil
                }
                #endif
                #if os(macOS)
                .overlay(
                    // macOS用の非表示ボタンでキーボードショートカットを検出
                    Button("") {
                        selectedPresentation = nil
                    }
                    .keyboardShortcut("z", modifiers: [.command, .control])
                    .opacity(0)
                    .frame(width: 0, height: 0)
                )
                #endif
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
                            VStack(alignment: .leading, spacing: 4) {
                                Text(presentation.title)
                                    .font(.headline)
                                    .fontWeight(.semibold)

                                Text(presentation.subtitle)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)

                                Text(presentation.date)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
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
