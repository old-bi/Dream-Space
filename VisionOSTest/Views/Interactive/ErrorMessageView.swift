//
//  ErrorMessageView.swift
//  VisionOSTest
//
//  Created by Tao on 2024/10/8.
//

import SwiftUI

struct ErrorMessageView: View {
    @EnvironmentObject var interactiveViewModel: InteractiveViewModel
    @Binding var isMessageShow: Bool // 添加 @Binding 属性
    
    var body: some View {
        if isMessageShow { // 根据 isMessageShow 的值显示或隐藏错误消息
            HStack {
                Text(interactiveViewModel.errorText)
                    .font(.system(size: 30, weight: .medium))
                    .cornerRadius(15)
                    .frame(width: 300)
                    .onAppear {
                        isMessageShow = true // 确保 isMessageShow 在视图出现时被设置为 true
                    }
            }
            .padding()
            .background(.brown.opacity(0.8))
            .cornerRadius(15)
        }
    }
}

