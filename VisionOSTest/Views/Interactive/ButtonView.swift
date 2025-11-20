//
//  ButtonView.swift
//  VisionOSTest
//
//  Created by Tao on 2024/10/8.
//

import SwiftUI
import RealityKit

struct ButtonView: View {
    @EnvironmentObject var interactiveViewModel: InteractiveViewModel
    @Binding var isImageShow: Bool // 添加 Binding
    @Binding var isMessageShow: Bool // 添加 Binding
    var resetParams: () -> Void
    @State private var isPreviousBtnClicked = false
    @State private var isResetBtnClicked = false
    @State private var isNextBtnClicked = false

    var body: some View {
        HStack(spacing: 100) {
            // 上一步按钮
            if interactiveViewModel.currentIndex != 0 {
                ZStack {
                    btnBackground()
                    
                    Model3D(named: "previousBtnMain") { btn in
                        btn
                            .model?.resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .gesture(
                                TapGesture()
                                    .onEnded({ _ in
                                        if !isPreviousBtnClicked {
                                            isPreviousBtnClicked = true
                                            DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 0.3) {
                                                isPreviousBtnClicked = false
                                                interactiveViewModel.currentIndex -= 1
                                                interactiveViewModel.currentInteractive = interactives[interactiveViewModel.currentIndex]
                                                interactiveViewModel.reloadToggle.toggle()
                                                isImageShow = false // 点击时隐藏图片
                                                isMessageShow = false // 点击时隐藏错误消息
                                            }
                                        }
                                    })
                            )
                    }
                    .offset(z: isPreviousBtnClicked ? -20 : 0)
                }
                .frame(width: 100, height: 100)
            } else {
                Color.clear
                    .frame(width: 100, height: 100)
            }

            // 重试按钮
            ZStack {
                btnBackground()
                
                Model3D(named: "resetBtnMain") { btn in
                    btn
                        .model?.resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .gesture(
                            TapGesture()
                                .onEnded({ _ in
                                    if !isResetBtnClicked {
                                        isResetBtnClicked = true
                                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 0.3) {
                                            isResetBtnClicked = false
                                            interactiveViewModel.reloadToggle.toggle()
                                            resetParams()
                                        }
                                    }
                                })
                        )
                }
                .offset(z: isResetBtnClicked ? -20 : 0)
            }
            .frame(width: 100, height: 100)

            // 下一步按钮
            if (interactiveViewModel.isSuccess || interactiveViewModel.currentInteractive.isDo == true) && interactiveViewModel.currentIndex < interactives.count - 1 {
                ZStack {
                    btnBackground()
                    
                    Model3D(named: "nextBtnMain") { btn in
                        btn
                            .model?.resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .gesture(
                                TapGesture()
                                    .onEnded({ _ in
                                        interactiveViewModel.errorText = ""
                                        if !isNextBtnClicked {
                                            isNextBtnClicked = true
                                            DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 0.3) {
                                                isNextBtnClicked = false
                                                resetParams()
                                                interactiveViewModel.currentIndex += 1
                                                interactiveViewModel.currentInteractive = interactives[interactiveViewModel.currentIndex]
                                                interactiveViewModel.reloadToggle.toggle()
                                                isImageShow = false // 点击时隐藏图片
                                                isMessageShow = false // 点击时隐藏错误消息
                                            }
                                        }
                                    })
                            )
                    }
                    .offset(z: isNextBtnClicked ? -20 : 0)
                }
                .frame(width: 100, height: 100)
            } else {
                Color.clear
                    .frame(width: 100, height: 100)
            }
        }
        .frame(maxWidth: .infinity)  // 确保 HStack 撑满屏幕
        .padding()
    }
}
