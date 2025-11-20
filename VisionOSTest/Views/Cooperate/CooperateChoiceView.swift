//
//  CooperateChoiceView.swift
//  VisionOSTest
//
//  Created by oldBi on 2024/7/18.
//

import SwiftUI
import RealityKit

struct CooperateChoiceView: View {
    @EnvironmentObject var stepViewModel: StepViewModel
    @EnvironmentObject var introduceViewModel: IntroduceViewModel
    @EnvironmentObject var cooperateViewModel: CooperateViewModel
    @State private var isPressed = Array(repeating: false, count: 4)
    @Binding var isCooperate4 : Bool
    @State private var isnext = false
    @State private var isTrue = false
    
    var body: some View {
        ZStack {
            Image("innerBackground4")
                .resizable()
                .scaledToFill()
                .opacity(0.8)
                .ignoresSafeArea()
            
            if(isnext) {
                VStack(spacing: 60) {
                    HStack(spacing: 40) {
                        Image("inspiration")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200)
                            .rotationEffect(.degrees(-5))
                        
                        Text(cooperateViewModel.currentCoopertae.message)
                            .font(.system(size: 35))
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.all, 20)
                            .cornerRadius(15)
                            .shadow(color: .gray, radius: 10, x: 0, y: 5)
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.white, lineWidth: 2)
                            )
                            .background(.gray.opacity(0.3))
                    }
                    
                    HStack {
                        DirectionArrowView(image: "arrow.left.circle.fill", text: "上一步", stateValue: $isnext)
                            .offset(x: 400)
                        
                        DirectionArrowView(image: "arrow.up.circle.fill", text: "返回顶部", stateValue: $isCooperate4)
                            .offset(x: 420)
                    }
                }
                .padding(.horizontal, 20)
            } else {
                VStack {
                    HStack {
                        ForEach(0..<3) { i in
                            if(i == cooperateViewModel.currentCoopertae.ans) {
                                ZStack {
                                    Button(action: {
                                        isPressed[i] = true
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                                            isPressed[i] = false
                                        }
                                        isTrue = true
                                    }) {
                                        if(isPressed[i]) {
                                            Image("true")
                                                .resizable().frame(width: 500,height: 710)
                                                .offset(x: -20)
                                        } else{
                                            Image("nil").resizable()
                                                .frame(width: 500,height: 400)
                                                .offset(x: -20, y: 25)
                                        }
                                    }//btn
                                    .frame(width: 260 ,height: 260)
                                    .buttonStyle(.plain)
                                    
                                    Model3D(named: cooperateViewModel.currentCoopertae.chooseModel[i]) { chair in
                                        chair
                                            .model?.resizable()
                                            .scaledToFit()
                                            .scaleEffect(CGFloat(cooperateViewModel.currentCoopertae.chooseScale))
                                            .frame(width:150, height: 150)
                                    }
                                }//ZStack
                                .padding()
                            } else {
                                ZStack {
                                    Button(action: {
                                        isPressed[i] = true
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                                            isPressed[i] = false
                                        }
                                    }) {
                                        if(isPressed[i]) {
                                            Image("false")
                                                .resizable()
                                                .frame(width: 500, height: 720)
                                                .offset(x: -35, y: -35)
                                        } else {
                                            Image("nil")
                                                .resizable().frame(width: 500, height: 400)
                                                .offset(x: -20, y: 26)
                                        }
                                    }
                                    .frame(width: 268 ,height: 265)
                                    .buttonStyle(.plain)
                                    
                                    Model3D(named: cooperateViewModel.currentCoopertae.chooseModel[i]) { chair in
                                        chair
                                            .model?.resizable()
                                            .scaledToFit()
                                            .scaleEffect(CGFloat(cooperateViewModel.currentCoopertae.chooseScale))
                                            .frame(width:150, height: 150)
                                    }
                                }//ZStack
                                .padding()
                            }
                        }
                    }
                    ZStack{
                        Button(action: {
                            isPressed[3] = true
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                                isPressed[3] = false
                            }
                        }) {
                            if(isPressed[3]) {
                                Image("falselong")
                                    .resizable()
                                    .frame(width: 900,height: 300)
                            } else {
                                Image("longnil")
                                    .resizable()
                                    .frame(width: 900,height: 300)
                                    .offset(y:5)
                            }
                        }
                        .buttonStyle(.plain)
                        .frame(width: 875,height: 210)
                        .offset(y: -20)
                        
                        Model3D(named: cooperateViewModel.currentCoopertae.chooseModel[3]) { chair in
                            chair
                                .model?.resizable()
                                .scaledToFit()
                                .scaleEffect(CGFloat(cooperateViewModel.currentCoopertae.chooseScale))
                                .frame(width:500,height: 300)
                        }
                    }//ZStack
                    if(isTrue) {
                        HStack {
                            Spacer()
                            DirectionArrowView(image: "arrow.right.circle.fill", text: "下一步", stateValue: $isnext)
                        }
                        .padding(.trailing, 40)
                        .padding(.bottom, 40)
                    }
                }
            }
        }
    }
}

#Preview (windowStyle: .automatic){
    CooperateChoiceView(isCooperate4: .constant(false))
        .environmentObject(CooperateViewModel())
}
