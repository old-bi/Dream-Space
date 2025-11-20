//
//  TrailingWindowView.swift
//  VisionOSTest
//
//  Created by Tao on 2024/10/8.
//

import SwiftUI
//右边框
struct TrailingWindowView: View {
    let ornamentSize: CGSize
    let spacerWidth: CGFloat
    @Binding var isImageShow: Bool // 添加 @Binding 属性

    var body: some View {
        if isImageShow {
            HStack {
                Spacer(minLength: spacerWidth)
                Rectangle()
                    .foregroundColor(.clear)
                    .background(
                        Image("r")
                            .resizable()
                            .scaledToFill()
                            .opacity(0.8)
                            .ignoresSafeArea(.all))
                    .glassBackgroundEffect()
                    .frame(
                        width: ornamentSize.width,
                        height: ornamentSize.height
                    )
                    .overlay {
                        ImageRemindView(isImageShow: $isImageShow) // 传递 binding
                    }
            }
            .rotation3DEffect(.degrees(-30), axis: .y)
        }
    }
}
