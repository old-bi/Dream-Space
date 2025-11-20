//
//  ImmersiveView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/6/27.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct StepImmersiveView: View {
    @EnvironmentObject var stepViewModel: StepViewModel
    @State private var scene: Entity? = nil
    @State private var previousEntity: Entity? = nil
    @State private var shouldUpdate: Bool = true
    
    var body: some View {
        RealityView { content in
            // 加入厂房等静态内容
            if let factory = try? await Entity(named: "factory"),
               let factory = factory.children.first?.children.first {
                factory.scale *= 1.8
                content.add(factory)
            }
            
            // 使用当前步骤的模型名称加载场景
            if let entity = createEntityForCurrentStep() {
                content.add(entity)
                // 更新 previousEntity
                previousEntity = entity
            }
        } update: { content in
            if shouldUpdate {
                // 移除之前的模型
                if let previousEntity = previousEntity {
                    content.remove(previousEntity)
                }
                
                if let entity = createEntityForCurrentStep() {
                    content.add(entity)
                    
                    //将状态更新放在视图更新周期之外，异步更新状态
                    DispatchQueue.main.async {
                        previousEntity = entity
                        shouldUpdate = false
                    }
                }
            }
        }
        .onAppear {
            loadScene()
        }
        .onChange(of: stepViewModel.currentStep.model) {
            loadScene()
        }
    }
    
    private func loadScene() {
        Task {
            do {
                let loadedScene = try await Entity(named: stepViewModel.currentStep.model)
                DispatchQueue.main.async {
                    shouldUpdate = true
                    scene = loadedScene
                }
            } catch {
                print("加载失败: \(error.localizedDescription)")
            }
        }
    }
    
    private func createEntityForCurrentStep() -> Entity? {
        guard let scene = scene else { return nil }
        
        let entity = Entity()
        entity.position.y = stepViewModel.currentStep.axiosY
        entity.position.z = stepViewModel.currentStep.axiosZ
        
        // 缩放模型
        scene.scale *= stepViewModel.currentStep.scale
        
        //播放模型所有可用动画
        scene.availableAnimations.forEach { animation in
            scene.playAnimation(animation.repeat())
        }
        
        entity.addChild(scene)
        
        return entity
    }
}

#Preview(windowStyle: .plain) {
    StepImmersiveView()
        .previewLayout(.sizeThatFits)
        .environmentObject(StepViewModel())
}
