//
//  IntroduceView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/7/14.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct IntroduceView: View {
    @EnvironmentObject var introduceViewModel: IntroduceViewModel
    
    @State private var selectedEntry: Entry?
    @State private var fieldToDisplay: String?
    @State private var currentEntryIndex: Int = 0
    
    @State private var leftButtonScale: CGFloat = 1.0
    @State private var rightButtonScale: CGFloat = 1.0
    @State private var keywordButtonScale: CGFloat = 1.0
    @State private var keyword1ButtonScale: CGFloat = 1.0
    
    @State private var leftArrowOffset: CGFloat = 0.0
    @State private var rightArrowOffset: CGFloat = 0.0
    @State private var leftArrowOpacity: Double = 1.0
    @State private var rightArrowOpacity: Double = 1.0
    
    func animateButton(scale: Binding<CGFloat>) {
        withAnimation(.easeInOut(duration: 0.2)) {
            scale.wrappedValue = 1.2
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            withAnimation(.easeInOut(duration: 0.2)) {
                scale.wrappedValue = 1.0
            }
        }
    }
    
    func animateArrow(left: Bool) {
        if left {
            withAnimation(.easeInOut(duration: 0.5)) {
                leftArrowOffset = -60
                leftArrowOpacity = 0
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                leftArrowOffset = 0
                leftArrowOpacity = 1
            }
        } else {
            withAnimation(.easeInOut(duration: 0.5)) {
                rightArrowOffset = 60
                rightArrowOpacity = 0
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                rightArrowOffset = 0
                rightArrowOpacity = 1
            }
        }
    }
    
    var body: some View {
        ZStack {
            Image("innerBackground1")
                .resizable()
                .scaledToFill()
                .opacity(0.8)
            
            HStack {
                Model3D(named: introduceViewModel.currentIntroduce.displayModel ?? introduceViewModel.currentIntroduce.model) { chair in
                    chair
                        .model?.resizable()
                        .scaledToFit()
                        .scaleEffect(CGFloat(introduceViewModel.currentIntroduce.displayScale))
                    //                    .phaseAnimator([false, true]) { model, rotateXYZ in
                    //                        model.rotation3DEffect(.degrees(rotateXYZ ? 720 : 0), axis: (x: 0, y: 5, z: 0))
                    //                    } animation: { rotateXYZ in
                    //                        .linear(duration: 8).repeatForever(autoreverses: false)
                    //                    }
                        .padding(.leading, introduceViewModel.currentIntroduce.pad)
                }
                Spacer()
                
                VStack {
                    if currentEntryIndex < entries.count {
                        let entry = entries[currentEntryIndex]
                        VStack {
                            Text(entry.name)
                                .font(.system(size: 75, weight: .bold))
                                .padding(.top, -35)
                                .background(BackdropBlurView(radius: 40))
                            //                        NavigationLink(destination: EntryDetailView(entry: entry, fieldToDisplay: "description")) {
                            NavigationLink(destination: BriefIntroductionView()) {
                                Text(entry.keyword)
                                    .font(.system(size: 30, weight: .medium))
                                    .padding()
                                    .background(Color.gray.opacity(0))
                                    .cornerRadius(10)
                                    .frame(width: 260, height: 80)
                                    .scaleEffect(keywordButtonScale)
                            }
                            .onTapGesture {
                                animateButton(scale: $keywordButtonScale)
                            }
                            
                            //                        NavigationLink(destination: EntryDetailView(entry: entry, fieldToDisplay: "functional")) {
                            //                            Text(entry.keyword1)
                            //                                .font(.system(size: 30, weight: .medium))
                            //                                .padding()
                            //                                .frame(width: 260, height: 80)
                            //                                .background(Color.gray.opacity(0))
                            //                                .cornerRadius(10)
                            //                                .scaleEffect(keyword1ButtonScale)
                            //                        }
                            //                        .onTapGesture {
                            //                            animateButton(scale: $keyword1ButtonScale)
                            //                        }
                        }
                        .buttonStyle(Button1Style())
                        .padding(.horizontal, 1)
                        .padding(.vertical, 30)
                        .cornerRadius(20)
                        .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 5)
                    }
                    
                    HStack(spacing: 60) {
                        Button(action: {
                            animateButton(scale: $leftButtonScale)
                            animateArrow(left: true)
                            if introduceViewModel.currentIndex > 0 {
                                introduceViewModel.currentIndex -= 1
                                introduceViewModel.currentIntroduce = introduces[introduceViewModel.currentIndex]
                            }
                            if currentEntryIndex > 0 {
                                currentEntryIndex -= 1
                            }
                            
                            introduceViewModel.reloadToggle.toggle()
                        }) {
                            Image(systemName: "arrowshape.left.fill")
                                .resizable()
                                .scaledToFit()
                                .padding()
                                .foregroundColor(Color.white.opacity(0.9))
                                .clipShape(Circle())
                                .offset(x: leftArrowOffset)
                                .opacity(leftArrowOpacity)
                        }
                        .frame(width: 130, height: 80)
                        .buttonStyle(Button1Style())
                        .background(Color.orange.opacity(0.5))
                        .cornerRadius(30)
                        .scaleEffect(leftButtonScale)
                        
                        Button(action: {
                            animateButton(scale: $rightButtonScale)
                            animateArrow(left: false)
                            if introduceViewModel.currentIndex < introduces.count - 1 {
                                introduceViewModel.currentIndex += 1
                                introduceViewModel.currentIntroduce = introduces[introduceViewModel.currentIndex]
                            }
                            if currentEntryIndex < entries.count - 1 {
                                currentEntryIndex += 1
                            }
                            introduceViewModel.reloadToggle.toggle()
                        }) {
                            Image(systemName: "arrowshape.right.fill")
                                .resizable()
                                .scaledToFit()
                                .padding()
                                .foregroundColor(Color.white.opacity(0.9))
                                .clipShape(Circle())
                                .offset(x: rightArrowOffset)
                                .opacity(rightArrowOpacity)
                        }
                        .frame(width: 130, height: 80)
                        .buttonStyle(Button1Style())
                        .background(Color.orange.opacity(0.5))
                        .cornerRadius(30)
                        .scaleEffect(rightButtonScale)
                    }
                    .padding(.top, 30)
                }
                .frame(width: 400)
                .padding(.trailing, 120)
                .background(Color.gray.opacity(0))
                .navigationBarTitleDisplayMode(.inline)
            }
            .padding(.top, -30)
            .onAppear {
                currentEntryIndex = introduceViewModel.currentIndex
            }
        }
    }
}

struct Button1Style: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(width: 210, height: 80)
            .background(
                Color.orange
                    .shadow(.inner(color: .white, radius: 5, x: configuration.isPressed ? 0 : 5, y: configuration.isPressed ? 0 : 5))
                    .shadow(.inner(color: .gray.opacity(0.5), radius: 5, x: configuration.isPressed ? 0 : -5, y: configuration.isPressed ? 0 : -5))
            )
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .shadow(color: .gray.opacity(0.2), radius: configuration.isPressed ? 0 : 10)
    }
}
#Preview(windowStyle: .automatic) {
    IntroduceView()
        .environmentObject(IntroduceViewModel())
}
