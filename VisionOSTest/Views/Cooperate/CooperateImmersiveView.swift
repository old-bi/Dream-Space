//
//  CooperateImmersiveView.swift
//  VisionOSTest
//
//  Created by oldBi on 2024/7/18.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct CooperateImmersiveView: View {
    @EnvironmentObject var cooperateViewModel: CooperateViewModel
    @State private var scene: Entity? = nil
    @State private var previousEntity: Entity? = nil
    @State private var shouldUpdate: Bool = true
    var body: some View {
        RealityView{ content in
            if let scene = scene {
                let entity = Entity()
                entity.position.y = cooperateViewModel.currentCoopertae.axiosY
                entity.position.z = cooperateViewModel.currentCoopertae.axiosZ
                
                // 缩放模型
                scene.scale *= cooperateViewModel.currentCoopertae.scale
                entity.addChild(scene)
                content.add(entity)
                
                scene.availableAnimations.forEach { animation in
                    scene.playAnimation(animation.repeat())
                }
                
                // 更新 previousEntity
                previousEntity = entity
            }
        } update: { content in
            if shouldUpdate {
            // 移除之前的模型
            if let previousEntity = previousEntity {
                content.remove(previousEntity)
            }
            
            // 使用当前步骤的模型名称加载场景
                if let scene = scene {
                    let entity = Entity()
                    entity.position.y = cooperateViewModel.currentCoopertae.axiosY
                    entity.position.z = cooperateViewModel.currentCoopertae.axiosZ
                    // 缩放模型
                    scene.scale *= cooperateViewModel.currentCoopertae.scale
                    entity.addChild(scene)
                    content.add(entity)
                    
                    // 更新 previousEntity
                    scene.availableAnimations.forEach { animation in
                        scene.playAnimation(animation.repeat())
                    }
                    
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
        .onChange(of: cooperateViewModel.currentCoopertae.model) {
            loadScene()
        }
    }
    private func loadScene() {
        Task {
            do {
                let loadedScene = try await Entity(named: cooperateViewModel.currentCoopertae.model)
                DispatchQueue.main.async {
                    shouldUpdate = true
                    scene = loadedScene
                }
            } catch {
                print("加载失败: \(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    CooperateImmersiveView()
}
