//
//  VisionOSTestApp.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/6/24.
//

import SwiftUI

@main
struct VisionOSTestApp: App {
    var stepViewModel = StepViewModel()
    var introduceViewModel = IntroduceViewModel()
    var cooperateViewModel = CooperateViewModel()
    var interactiveViewModel = InteractiveViewModel()
    
    var body: some Scene {
        WindowGroup(id: "home") {
            FirstView()
                .frame(
                    minWidth: 1300, maxWidth: 1300,
                    minHeight: 770, maxHeight: 770
                )
                .environmentObject(stepViewModel)
                .environmentObject(introduceViewModel)
                .environmentObject(cooperateViewModel)
                .environmentObject(interactiveViewModel)
        }
        .windowResizability(.contentSize)
       
        WindowGroup(id: "step") {
            StepView()
        }
        .windowStyle(.automatic)
       
        // 沉浸式视图，只有在运行的时候才能看到
        ImmersiveSpace(id: "ImmersiveSpace") {
            StepImmersiveView()
                .background(Color.clear)
                .environmentObject(stepViewModel)
        }
        
        WindowGroup(id: "display") {
            DisplayModelView()
                .environmentObject(stepViewModel)
        }
        .windowStyle(.automatic)
        
        ImmersiveSpace(id: "introduce") {
            IntroduceImmersiveView()
                .background(Color.clear)
                .environmentObject(introduceViewModel)
        }
        
        WindowGroup(id: "video") {
            PlayerViewContainer()
                .environmentObject(stepViewModel)
        }
        
        ImmersiveSpace(id:"cim"){
            CooperateImmersiveView()
                .background(Color.clear)
                .environmentObject(cooperateViewModel)
        }
        
        ImmersiveSpace(id: "CollisionsAndDrag") {
            DragAndColliderView()
                .background(Color.clear)
                .environmentObject(interactiveViewModel)
        }
    }
}
