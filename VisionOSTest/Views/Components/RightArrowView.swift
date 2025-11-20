//
//  ArrowView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/7/23.
//

import SwiftUI

struct RightArrowView: View {
    @EnvironmentObject var cooperateViewModel: CooperateViewModel
    @State private var offset: CGSize = .zero
    @State private var opacity: Double = 1.0
    @Binding var isCooperate2: Bool
    var index: Int = 0
    
    var body: some View {
        Image(systemName: "arrowshape.right.fill")
            .resizable()
            .frame(width: 40, height: 40)
            .offset(offset)
            .opacity(opacity)
            .gesture(
                DragGesture()
                    .onChanged { gesture in
                        withAnimation {
                            self.offset = gesture.translation
                            self.opacity = 1.0 - min(max(Double(gesture.translation.width / 100), 0), 1)
                        }
                    }
                    .onEnded { gesture in
                        withAnimation {
                            if gesture.translation.width > 30 {
                                cooperateViewModel.currentCoopertae = cooperates[index]
                                isCooperate2 = true
                            } else {
                                self.offset = .zero
                                self.opacity = 1.0
                            }
                        }
                    }
            )
        //多种手势
            .simultaneousGesture(
                TapGesture().onEnded {
                    cooperateViewModel.currentCoopertae = cooperates[index]
                    isCooperate2 = true
                }
            )
            .onAppear {
                self.offset = .zero
                self.opacity = 1.0
            }
    }
}

