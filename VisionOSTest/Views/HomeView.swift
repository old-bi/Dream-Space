//
//  HomeView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/6/25.
//

import SwiftUI

struct HomeView: View {
    @State private var selectedIndex = 0
    @State private var isButtonClicked = false
    @EnvironmentObject var stepViewModel: StepViewModel
    @EnvironmentObject var introduceViewModel: IntroduceViewModel
    @EnvironmentObject var cooperateViewModel: CooperateViewModel
    @EnvironmentObject var interactiveViewModel: InteractiveViewModel
    @Environment(\.openImmersiveSpace) var openImmersiveSpace
    @Environment(\.dismissImmersiveSpace) var dismissImmersiveSpace
    
    var body: some View {
        ZStack {
            Image(backgroundList[selectedIndex])
                .resizable()
                .frame(height: 770)
                .opacity(0.7)
            
            VStack {
                Spacer()
                BackdropBlurView(radius: 20)
                    .frame(height: 200)
            }
            
            VStack(alignment: .leading) {
                Spacer()
                HStack(spacing: 50) {
                    NavigationLink {
                        getDestinationView(index: selectedIndex)
                            .onAppear {
                                isButtonClicked = true
                                Task {
                                    if selectedIndex == 0 {
                                        // 避免Description返回时再打开一个沉浸式视图的线程错误
                                        if !introduceViewModel.isDescriptionOpened {
                                            await openImmersiveSpace(id: "introduce")
                                        }
                                    } else if selectedIndex == 1 {
                                        await openImmersiveSpace(id: "ImmersiveSpace")
                                    } else if selectedIndex == 2 {
                                        await openImmersiveSpace(id: "CollisionsAndDrag")
                                    }
                                }
                            }
                    } label: {
                        Text("开始体验")
                            .font(.system(size: 25))
                            .padding()
                    }
                    //.glassBackgroundEffect(in: .capsule)
                    .buttonBorderShape(.roundedRectangle)
                    
                    Text(homeTitleList[selectedIndex])
                        .font(.system(size: 30, weight: .black))
                    
                    VStack(alignment: .leading) {
                        Text(homeContentList[selectedIndex])
                            .font(.system(size: 30, weight: .bold))
                    }
                    
                    Spacer()
                }
                .frame(height: 200)
                .padding(.horizontal, 50)
            }
        }
        .ornament(attachmentAnchor: .scene(.leading), ornament: {
            VStack {
                ForEach(0..<4) { index in
                    Button {
                        selectedIndex = index
                    } label: {
                        Label(homeTitleList[index], systemImage: systemImageList[index])
                    }
                    .padding(12)
                    .background(selectedIndex == index ? .gray : .clear).clipShape(Circle())
                }
            }
            .glassBackgroundEffect(in: .rect(cornerRadius: 50))
            .buttonStyle(.borderless)
            .labelStyle(.iconOnly)
            .padding(.trailing, 100)
        })
        .onAppear {
            Task {
                if selectedIndex != 3 && isButtonClicked {
                    await dismissImmersiveSpace()
                }
            }
        }
    }
    
    func getDestinationView(index: Int) -> some View {
        if index == 1 {
            return AnyView(StepView().environmentObject(stepViewModel))
        } else if index == 3 {
            return AnyView(CooperateView().environmentObject(cooperateViewModel))
        } else if index == 0 {
            return AnyView(IntroduceView().environmentObject(introduceViewModel))
        } else {
            return AnyView(InteractiveView().environmentObject(interactiveViewModel))
        }
    }
}

#Preview(windowStyle: .automatic) {
    NavigationView {
        HomeView()
    }
    .navigationViewStyle(.stack)
    .environmentObject(StepViewModel())
    .environmentObject(IntroduceViewModel())
    .environmentObject(CooperateViewModel())
    .environmentObject(InteractiveViewModel())
}
