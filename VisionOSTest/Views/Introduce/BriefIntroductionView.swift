//
//  BriefIntroductionView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/9/3.
//

import SwiftUI

struct BriefIntroductionView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var introduceViewModel: IntroduceViewModel
    @State private var isShowingBriefs = true
    @State private var gridLayout: [GridItem] = [GridItem(.flexible()), GridItem(.flexible())]
    @State private var imageScale: CGFloat = 1.0
    
    var body: some View {
        ZStack {
            Image("innerBackground1")
                .resizable()
                .scaledToFill()
                .opacity(0.8)
            
            VStack(alignment: .center, spacing: 30) {
                if !introduceViewModel.isSelected {
                    ZStack {
                        BackdropBlurView(radius: 20)
                            .frame(width: 1150, height: 250)
                        
                        HStack {
                            Image("star")
                                .resizable()
                                .scaledToFit()
                            Image("try1try")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 300 * imageScale, height: 300 * imageScale)
                                .animation(
                                    Animation.easeInOut(duration: 1.0)
                                        .repeatForever(autoreverses: true),
                                    value: imageScale
                                )
                                .onAppear {
                                    imageScale = 1.5
                                }
                            Image("star")
                                .resizable()
                                .scaledToFit()
                                .scaleEffect(x: -1, y: 1)
                            
                        }
                        .padding()
                    }
                } else {
                    let index = introduceViewModel.selectedIndex
                    let components = introduceViewModel.currentIntroduce.components
                    
                    let safeIndex = components.indices.contains(index) ? index : 0
                    Button(action: {}) {
                        Text("   \(components[safeIndex])   ")
                            .font(.system(size: 40))
                            .frame(height: 90)
                            .background(.orange)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .buttonStyle(.plain)

                    Spacer()
                    
                    HStack {
                        Text(isShowingBriefs ? introduceViewModel.currentIntroduce.descriptions[safeIndex] : introduceViewModel.currentIntroduce.attentions[safeIndex])
                            .font(.system(size: 40))
                            .padding(.all, 25)
                            .background(LinearGradient(colors: [Color(#colorLiteral(red: 0.6557668447, green: 0.4333959222, blue: 0.3086195588, alpha: 1)), Color(#colorLiteral(red: 0.8715737462, green: 0.5626041293, blue: 0.3706784546, alpha: 1))], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .glassBackgroundEffect()
                    }
                    .padding(.horizontal, 130)

                    Spacer()
                    
                    HStack {
                        Button(action: {
                            withAnimation {
                                isShowingBriefs = true
                            }
                        }) {
                            Text("工具简介")
                                .frame(maxWidth: 100)
                                .padding()
                                .background(isShowingBriefs ? .orange : .clear)
                                .bold()
                        }
                        
                        Button(action: {
                            withAnimation {
                                isShowingBriefs = false
                            }
                        }) {
                            Text("注意事项")
                                .frame(maxWidth: 100)
                                .padding()
                                .background(!isShowingBriefs ? .orange : .clear)
                                .bold()
                        }
                    }
                    .cornerRadius(10)
                    .font(.system(size: 40))
                    .background(Color(#colorLiteral(red: 0.846, green: 0.733, blue: 0.626, alpha: 1)).opacity(0.5))
                    .cornerRadius(12)
                    .buttonStyle(.plain)
                    .foregroundColor(.white)
                    .padding(8)
                }
            }
            .padding(.vertical, 80)
            .navigationBarBackButtonHidden()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .overlay(alignment: .topTrailing, content: {
                VStack {
                    HStack {
                        Spacer()
                        Button {
                            self.presentationMode.wrappedValue.dismiss()
                        } label: {
                            Image(systemName: "xmark.app")
                                .foregroundStyle(.orange)
                                .font(.system(size: 60, weight: .bold))
                        }
                        .frame(width: 53.3, height: 53.3)
                        .padding(.top, 86.7)
                        .padding(.trailing, 45)
                        .buttonStyle(.plain)
                    }
                    Spacer()
                }
            })
        }
        .onAppear {
            introduceViewModel.isDescription = true
            introduceViewModel.reloadToggle.toggle()
            introduceViewModel.isDescriptionOpened = true
            introduceViewModel.isSelected = false
        }
        .onDisappear {
            introduceViewModel.isDescription = false
            introduceViewModel.reloadToggle.toggle()
        }
    }
}
#Preview(windowStyle: .automatic) {
    BriefIntroductionView()
        .environmentObject(IntroduceViewModel())
}
