//
//  ShapeSuccessSlide.swift
//  MySlides
//
//  Created by Akihiro Matsuyama on 2025/05/15.
//

import SwiftUI
import SlideKit

@Slide
public struct ShapeSuccessSlide: View {
    @State private var toggle = false
    
    public init() {}
    public var body: some View {
        HStack {
            Spacer()
            Code(code)
                .font(.system(size: 22))
                .padding()
                .border(.black, width: 1)
            Spacer()
            VStack(spacing: 100) {
                NonAnimatedBar(width:  toggle ? 550 : 100)
                    .frame(height: 30)
                
                AnimatedBar(width: toggle ? 550 : 100)
                    .frame(height: 30)
                
                
                Button(action: {
                    withAnimation(.easeInOut(duration: 2)) {
                        toggle.toggle()
                    }
                }) {
                    Text("切り替え")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                }
                .frame(width: 300)
                .cornerRadius(10)
                .shadow(radius: 3)
            }
            .frame(width: 600)
            Spacer()
        }
    }

    var code: String {
        """
        struct ContentView: View {
            @State private var toggle = false

            var body: some View {
                VStack() {
                    NonAnimatedBar(width: toggle ? 550 : 100)
        
                    AnimatedBar(width: toggle ? 550 : 100)
        
                    Button(action: {
                        withAnimation(.easeInOut(duration: 2)) {
                            toggle.toggle()
                        }
                    }) {
                        Text("切り替え")
                    }
                }
            }
        }
        struct AnimatedBar: Shape {
            var width: CGFloat
        
            var animatableData: CGFloat {
                get { width }
                set { width = newValue }
            }
        
            func path(in rect: CGRect) -> Path {
                var path = Path()
                let barRect = CGRect(x: 0,
                                     y: 0,
                                     width: width,
                                     height: rect.height)
                path.addRoundedRect(in: barRect,
                                    cornerSize: CGSize(width: 8, height: 8))
                return path
            }
        }
        """
    }
    
//    var body: some View {
//        VStack(spacing: 50) {
//            Text("🔵 Animatableあり（滑らか）")
//            AnimatedBar(width: toggle ? 300 : 100)
//                .fill(Color.blue)
//                .frame(height: 30)
//
//            Text("🔴 Animatableなし（カクッと）")
//            NonAnimatedBar(width: toggle ? 300 : 100)
//                .fill(Color.red)
//                .frame(height: 30)
//
//            Button("切り替え") {
//                withAnimation(.easeInOut(duration: 2)) {
//                    toggle.toggle()
//                }
//            }
//            .font(.title)
//            .padding(.top, 50)
//        }
//        .padding()
//    }
}

// MARK: - Animatableあり
struct AnimatedBar: Shape {
    var width: CGFloat
    
    var animatableData: CGFloat {
        get { width }
        set { width = newValue }
    }
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let barRect = CGRect(x: 0, y: 0, width: width, height: rect.height)
        path.addRoundedRect(in: barRect, cornerSize: CGSize(width: 8, height: 8))
        return path
    }
}


#Preview {
    ShapeSuccessSlide()
}
