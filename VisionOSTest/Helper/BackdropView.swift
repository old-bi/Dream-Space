//
//  TestView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/10/17.
//

import SwiftUI

struct TestView: View {
    var body: some View {
        ZStack {
            Image("factory_scene")
                .resizable()
            
            VStack {
                Spacer()
                BackdropBlurView(radius: 6)
                    .frame(height: 150)
            }
        }
    }
}

struct BackdropView: UIViewRepresentable {

    func makeUIView(context: Context) -> UIVisualEffectView {
        let view = UIVisualEffectView()
        let blur = UIBlurEffect()
        let animator = UIViewPropertyAnimator()
        animator.addAnimations { view.effect = blur }
        animator.fractionComplete = 0
        animator.stopAnimation(false)
        animator.finishAnimation(at: .current)
        return view
    }
    
    func updateUIView(_ uiView: UIVisualEffectView, context: Context) { }
    
}

/// A transparent View that blurs its background
struct BackdropBlurView: View {
    
    let radius: CGFloat
    
    @ViewBuilder
    var body: some View {
        BackdropView().blur(radius: radius)
    }
    
}
