//
//  CoooperateStepView.swift
//  VisionOSTest
//
//  Created by oldBi on 2024/7/19.
//

import SwiftUI

struct CoooperateStepView: View {
    @State var cooperateIndex: Int = 0
    @Binding var isCooperate3: Bool
    @EnvironmentObject var cooperateViewModel: CooperateViewModel
    @Environment(\.openWindow) var openWindow
    @Environment(\.dismissWindow) var dismissWindow
    @Environment(\.openImmersiveSpace) var openImmersiveSpace
    @Environment(\.dismissImmersiveSpace) var dismissImmersiveSpace
    
    var body: some View {
        ZStack {
            Image("innerBackground4")
                .resizable()
                .scaledToFill()
                .opacity(0.8)
                .ignoresSafeArea()
            
            VStack {
                BackdropBlurView(radius: 20)
                    .frame(width: 1050, height: 250)
            }
            
            VStack {
                Text(cooperateViewModel.currentCoopertae.question)
                    .font(.system(size: 50))
                    .frame(width: 1000)
                
                HStack {
                    NavigationLink(destination: CooperateChoiceView(isCooperate4: self.$isCooperate3)
                        .environmentObject(cooperateViewModel)
                    ) {
                        HStack {
                            Image(systemName: "arrow.right.circle.fill")
                                .resizable()
                                .frame(width: 50, height: 50)
                                .foregroundColor(.white)
                            
                            Text("下一步")
                                .padding(.trailing, 20)
                                .font(.system(size: 20, weight: .black))
                        }
                        .background(
                            LinearGradient(gradient: Gradient(colors: [Color.orange, Color.red]), startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                        .cornerRadius(25)
                        .shadow(color: .gray, radius: 10, x: 0, y: 5)
                    }
                    .offset(x: 400)
                    .tint(Color.clear)
                }
            }
//            .padding(.all, 30)
//            .background(.gray.opacity(0.6))
//            .cornerRadius(20)
        }
        .onAppear {
            Task {
                await openImmersiveSpace(id: "cim")
            }
        }
        .onDisappear {
            Task {
                await dismissImmersiveSpace()
            }
        }
    }
}

#Preview {
    CoooperateStepView(isCooperate3: .constant(false))
        .environmentObject(CooperateViewModel())
}
