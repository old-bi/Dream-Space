//
//  ImageRemindView.swift
//  VisionOSTest
//
//  Created by Tao on 2024/10/8.
//

import SwiftUI
struct ImageRemindView: View {
    @EnvironmentObject var interactiveViewModel: InteractiveViewModel
    @Binding var isImageShow: Bool // 添加 @Binding 属性

    var body: some View {
        VStack {
            if interactiveViewModel.errorText != "" {
                Image(interactiveViewModel.isSuccess ? interactiveViewModel.currentInteractive.correctPictureList : interactiveViewModel.currentInteractive.wrongPictureList)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 520)
                    .cornerRadius(15)
                    .onAppear {
                        isImageShow = true
                    }
            }
        }
        .frame(width: 330, height: 250)
        .background(.brown.opacity(0.8))
        .cornerRadius(15)
        .onChange(of: interactiveViewModel.errorText) { newValue in
            isImageShow = newValue != "" // 实时更新状态
        }
    }
}
