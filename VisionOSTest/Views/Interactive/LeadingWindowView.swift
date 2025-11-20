//
//  LeadingWindowView.swift
//  VisionOSTest
//
//  Created by Tao on 2024/10/8.
//

import SwiftUI
//左边框
struct LeadingWindowView: View {
    let ornamentSize: CGSize
    let spacerWidth: CGFloat
    @Binding var isMessageShow: Bool // 添加 @Binding 属性
    
    var body: some View {
        HStack {
            Rectangle()
                .foregroundColor(.clear)
                                .background(
                                    Image("l")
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
                    ErrorMessageView(isMessageShow: $isMessageShow)
                }
            
            Spacer(minLength: spacerWidth)
        }
        .rotation3DEffect(.degrees(30), axis: .y)
    }
}

