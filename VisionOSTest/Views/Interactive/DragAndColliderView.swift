//
//  DragAndColliderView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/8/11.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct DragAndColliderView: View {
    // 父物体，必须有Input Target 和 Collision 如没有那就赋值collider
    @State private var obj: Entity?
    // 碰撞体，有Collision
    @State private var collider: Entity?
    // 需要点击的物体
    @State private var clickObj: Entity?
    // 带有动画的部件
    @State private var animationComponent: Entity?
    @State private var particleEntity: Entity?
    // 碰撞后播放动画的物体
    @State private var animationAfterColliderObj: Entity?
    // 拖动开始时间
    @State private var dragStartTime: Date?
    @State private var subscription: EventSubscription?
    @EnvironmentObject var interactiveViewModel: InteractiveViewModel
    
    var body: some View {
        VStack {
            RealityView { content in
                if let scene = try? await Entity(named: interactiveViewModel.currentInteractive.model) {
                    scene.scale *= interactiveViewModel.currentInteractive.jqScale
                    scene.position.z = -1.2
                    content.add(scene)
                    // 由于只加入了scene一个Entity，实为在scene中查找名为xxx的实体
                    obj = content.entities.first?.findEntity(named: interactiveViewModel.currentInteractive.obj)
                    collider = content.entities.first?.findEntity(named: interactiveViewModel.currentInteractive.collider)
                    clickObj = content.entities.first?.findEntity(named: interactiveViewModel.currentInteractive.clickObj)
                    animationAfterColliderObj = content.entities.first?.findEntity(named: interactiveViewModel.currentInteractive.animationAfterColliderObj)
                    // 触发粒子效果
                    particleEntity = content.entities.first?.findEntity(named: "ParticleEmitter")
                    particleEntity?.isEnabled = false
                    animationComponent = content.entities.first?.findEntity(named: interactiveViewModel.currentInteractive.animationComponent)
                    if interactiveViewModel.currentInteractive.animationAlwaysPlay {
                        animationComponent?.availableAnimations.forEach { animation in
                            animationComponent?.playAnimation(animation.repeat())
                        }
                    }
                    subscription = content.subscribe(to: CollisionEvents.Began.self, on: collider) { collisionEvent in
                        if collisionEvent.entityB.name != obj?.name {
                            // 只播放一次动画的部件
                            if !interactiveViewModel.currentInteractive.animationAlwaysPlay {
                                animationComponent?.availableAnimations.forEach { animation in
                                    animationComponent?.playAnimation(animation)
                                }
                            }
                            // 如果不期望碰撞的话
                            if collisionEvent.entityB.name == interactiveViewModel.currentInteractive.notExceptCollider {
                                interactiveViewModel.errorText = interactiveViewModel.currentInteractive.colliderError
                                SoundManager.shared.playSound(named: "ErrorMusic")
                                interactiveViewModel.currentInteractive.isColliderFailed = true
                            } else {
                                // 与目标点相撞
                                interactiveViewModel.currentInteractive.isColliderSuccess = true
                                // 没有拖动检测，即为只有碰撞检测时，播放成功动画
                                if !interactiveViewModel.currentInteractive.hasDragDetermine && !interactiveViewModel.currentInteractive.isColliderFailed {
                                    obj?.isEnabled = false
                                    playAnimationAfterCollision()
                                }
                            }
                            print("💥  \(collisionEvent.entityA.name) 和 \(collisionEvent.entityB.name) 碰撞了")
                        }
                    }
                }
            }
            // 为视图分配一个唯一标识符，当该标识符发生变化时，SwiftUI 会认为这是一个新的视图实例，从而重新创建视图
            .id(interactiveViewModel.reloadToggle)
            .simultaneousGesture(
                DragGesture()
                    .targetedToEntity(obj ?? Entity())
                    .onChanged { value in
                        guard let obj, let parent = obj.parent else {
                            return
                        }
                        if dragStartTime == nil {
                            dragStartTime = Date()
                        }
                        // 拖动时触发粒子效果
                        particleEntity?.isEnabled = true
                        let newPosition = value.convert(value.location3D, from: .local, to: parent)
                        let limitedPosition = limitMovement(entity: obj, newPosition: newPosition, directions: interactiveViewModel.currentInteractive.directions)
                        obj.position = limitedPosition
                    }
                    .onEnded { _ in
                        guard let startTime = dragStartTime else { return }
                        particleEntity?.isEnabled = false
                        if interactiveViewModel.currentInteractive.needRecordDragTime {
                            let dragDuration = Date().timeIntervalSince(startTime)
                            print(dragDuration)
                            if dragDuration > interactiveViewModel.currentInteractive.dragTime {
                                if interactiveViewModel.currentInteractive.hasColliderDetermine {
                                    if interactiveViewModel.currentInteractive.isColliderSuccess {
                                        interactiveViewModel.currentInteractive.isDragSuccess = true
                                        playAnimationAfterCollision()
                                    }
                                } else {
                                    // 翻转次数为奇数，即粗糙面被打磨时
                                    if interactiveViewModel.currentInteractive.needRotation {
                                        if interactiveViewModel.rotationNum % 2 == 1 {
                                            interactiveViewModel.currentInteractive.isDragSuccess = true
                                            playAnimationAfterCollision()
                                        }
                                    } else {
                                        interactiveViewModel.currentInteractive.isDragSuccess = true
                                    }
                                }
                            } else {
                                // 显示错误
                                interactiveViewModel.errorText = interactiveViewModel.currentInteractive.dragError
                                SoundManager.shared.playSound(named: "ErrorMusic")
                                print("时间太短")
                                interactiveViewModel.currentInteractive.isDragSuccess = false
                            }
                        }
                        dragStartTime = nil
                    }
            )
            .simultaneousGesture(
                SpatialTapGesture()
                    .targetedToEntity(clickObj ?? Entity())
                    .onEnded { value in
                        //                        clickObj?.removeFromParent()
                        clickObj?.isEnabled = false
                    }
            )
            .simultaneousGesture(
                RotationGesture()
                    .targetedToEntity(obj ?? Entity())
                    .onEnded { value in
                        if interactiveViewModel.currentInteractive.needRotation {
                            rotateObject180Degrees(obj: obj, axis: SIMD3<Float>(0, 1, 0), rotationDirection: value.degrees > 0 ? true : false)
                            interactiveViewModel.rotationNum += 1
                        }
                    }
            )
        }
    }
    
    // 用于根据数组限制实体的移动方向
    func limitMovement(entity: Entity, newPosition: SIMD3<Float>, directions: [String]) -> SIMD3<Float> {
        var limitedPosition = newPosition
        
        if directions.contains("x") {
            // 此时实体的x值还未更新，那么在这里赋值后x会保留原值，即在x轴方向并未移动
            limitedPosition.x = entity.position.x
        }
        if directions.contains("y") {
            limitedPosition.y = entity.position.y
        }
        if directions.contains("z") {
            limitedPosition.z = entity.position.z
        }
        
        return limitedPosition
    }
    
    func playAnimationAfterCollision() {
        animationAfterColliderObj?.availableAnimations.forEach { animation in
            animationAfterColliderObj?.playAnimation(animation)
        }
    }
    
    func rotateObject180Degrees(obj: Entity?, axis: SIMD3<Float>, rotationDirection: Bool) {
        let targetRotationAngle: Float = rotationDirection ? .pi : -.pi
        let duration: TimeInterval = 0.3
        let frameRate: TimeInterval = 1.0 / 60.0
        let totalFrames = Int(duration / frameRate)
        var currentFrame = 0
        
        let currentRotation = obj?.transform.rotation ?? simd_quatf(angle: 0, axis: axis)
        
        Timer.scheduledTimer(withTimeInterval: frameRate, repeats: true) { timer in
            let interpolationFactor = Float(currentFrame) / Float(totalFrames)
            let incrementalRotation = simd_quatf(angle: interpolationFactor * targetRotationAngle, axis: axis)
            
            obj?.transform.rotation = simd_mul(currentRotation, incrementalRotation)
            
            currentFrame += 1
            if currentFrame >= totalFrames {
                timer.invalidate()
                obj?.transform.rotation = simd_mul(currentRotation, simd_quatf(angle: targetRotationAngle, axis: axis))
            }
        }
    }
}

#Preview {
    DragAndColliderView()
        .environmentObject(InteractiveViewModel())
}
