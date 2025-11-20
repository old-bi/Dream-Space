//
//  InteractiveView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/8/13.
//

import SwiftUI
import AVFoundation

struct InteractiveView: View {
    @EnvironmentObject var interactiveViewModel: InteractiveViewModel
    @State private var isImageShow = false // 添加状态变量
    @State private var isMessageShow = false
    private let ornamentSize: CGSize = .init(width: 400, height: 720)
    private let ornamentSpacing: CGFloat = 80
    private var spacerWidth: CGFloat {
        ornamentSize.width + ornamentSpacing
    }
    private let BtornamentSize: CGSize = .init(width: 1000, height: 200)
    private let BtornamentSpacing: CGFloat = 80
    private var BtspacerWidth: CGFloat {
        ornamentSize.width + ornamentSpacing
    }

    var body: some View {
        ZStack {
            Image("innerBackground3")
                .resizable()
                .scaledToFill()
                .opacity(0.8)
    
            OperationMessageView()
                .frame(width: 900)
        }
            .onAppear {
                interactiveViewModel.errorText = ""
                resetParams()
            }
            .onChange(of: interactiveViewModel.isSuccess) { newValue in
                if newValue {
                    interactiveViewModel.errorText = interactiveViewModel.currentInteractive.explain
                    SoundManager.shared.playSound(named: "CorrectMusic")
                    interactives[interactiveViewModel.currentIndex].isDo = true
                }
            }
            .onChange(of: interactiveViewModel.errorText) { newValue in
                isImageShow = newValue != "" // 实时更新 isImageShow
                isMessageShow = newValue != "" // 实时更新 isMessageShow
            }
            .ornament(attachmentAnchor: .scene(.bottom)) {
                BottomWindowView(BtornamentSize: BtornamentSize, BtspacerWidth: BtspacerWidth,isImageShow: $isImageShow,isMessageShow: $isMessageShow, resetParams: resetParams)
                    .padding(.top)
                    .offset(x: -250, y: -20)
            }
            .ornament(attachmentAnchor: .scene(.trailing)) {
                TrailingWindowView(ornamentSize: ornamentSize, spacerWidth: spacerWidth, isImageShow: $isImageShow) // 传递 binding
            }
            // 根据 isMessageShow 的值来控制 LeadingWindowView 的显示
            .ornament(attachmentAnchor: .scene(.leading)) {
                if isMessageShow {
                    LeadingWindowView(ornamentSize: ornamentSize, spacerWidth: spacerWidth, isMessageShow: $isMessageShow)
                       
                }
            }
    }

    func resetParams() {
        interactiveViewModel.currentInteractive.isColliderFailed = false
        if interactiveViewModel.currentInteractive.hasColliderDetermine {
            interactiveViewModel.currentInteractive.isColliderSuccess = false
        }
        if interactiveViewModel.currentInteractive.hasDragDetermine {
            interactiveViewModel.currentInteractive.isDragSuccess = false
        }
        interactiveViewModel.rotationNum = 0
    }
}

#Preview(windowStyle: .automatic) {
    InteractiveView()
        .environmentObject(InteractiveViewModel())
}
