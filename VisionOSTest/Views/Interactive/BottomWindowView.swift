//
//  BottomWindowView.swift
//  VisionOSTest
//
//  Created by Tao on 2024/10/8.
//

import SwiftUI
//底部框放按钮
struct BottomWindowView: View {
    let BtornamentSize: CGSize
    let BtspacerWidth: CGFloat
    @Binding var isImageShow: Bool // 添加 Binding
    @Binding var isMessageShow: Bool // 添加 Binding
    var resetParams: () -> Void

    var body: some View {
        VStack{
            Spacer(minLength: 200)
            HStack {
                Spacer(minLength: BtspacerWidth)
                Rectangle()
                    .foregroundColor(.clear)
                    .frame(
                        width: BtornamentSize.width,
                        height: BtornamentSize.height
                    )
                    .overlay {
                        ButtonView(isImageShow: $isImageShow, isMessageShow: $isMessageShow, resetParams: resetParams)
                    }
            }
            .rotation3DEffect(.degrees(30), axis: .x)
        }
    }
}
