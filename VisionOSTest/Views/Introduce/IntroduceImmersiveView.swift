//
//  IntroduceView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/7/14.
//

import SwiftUI
import RealityKit

struct IntroduceImmersiveView: View {
    @EnvironmentObject var introduceViewModel: IntroduceViewModel
    @State private var model: Entity = Entity()
    @State private var modelName: String = ""
    @State private var tapLocation: SIMD3<Float> = SIMD3<Float>(200.0, 200.0, 200.0)

    var body: some View {
        let index = introduceViewModel.selectedIndex
        let components = introduceViewModel.currentIntroduce.components
        let safeIndex = components.indices.contains(index) ? index : 0

        RealityView { content, attachments in
            if introduceViewModel.isDescription {
                modelName = introduceViewModel.currentIntroduce.descriptionModelName ?? "taijuBase1"
            } else {
                introduceViewModel.isDescriptionOpened = false
                modelName = introduceViewModel.currentIntroduce.model
            }
            if let loadedModel = try? await Entity(named: modelName) {
                model = loadedModel
                updateModel(model)
//                skyModel.addSkybox(for: Destination.factory)
                content.add(model)
            }
            tapLocation = SIMD3<Float>(200.0, 200.0, 200.0)
        } update: { content, attachments in
            if introduceViewModel.isDescription {
                if let glassCubeAttachment = attachments.entity(for: "component") {
                    glassCubeAttachment.position = tapLocation
                    glassCubeAttachment.transform.rotation = simd_quatf(angle: (.pi / 2) * Float(abs(introduceViewModel.currentIntroduce.rotations[safeIndex]) - 2), axis: SIMD3<Float>(0, 1, 0))
                    model.addChild(glassCubeAttachment)
                }
            }
        } attachments: {
            Attachment(id: "component") {
                VStack {
                    Text(components[safeIndex])
                }
                .padding(.all, 10)
                .glassBackgroundEffect()
            }
        }
        .id(introduceViewModel.reloadToggle)
        .gesture(
            SpatialTapGesture()
                .targetedToEntity(model)
                .onEnded { value in
                    model.availableAnimations.forEach { animation in
                        model.playAnimation(introduceViewModel.currentIntroduce.isRepeat ? animation.repeat() : animation)
                    }
                    if introduceViewModel.isDescription {
                        if let index = convertStringToNumber(value.entity.name) {
                            introduceViewModel.isSelected = true
                            introduceViewModel.selectedIndex = index
                            tapLocation = value.convert(value.location3D, from: .local, to: model)
                            let rotation = introduceViewModel.currentIntroduce.rotations[index]
                            let distance = Float(introduceViewModel.currentIntroduce.distances[index])
                            if rotation == 2 || rotation == -4 {
                                tapLocation.x += (0.05 + distance)
                            } else if rotation == 3 || rotation == -1 {
                                tapLocation.z -= (0.05 + distance)
                            } else if rotation == 1 || rotation == -3 {
                                tapLocation.z += (0.05 + distance)
                            } else if rotation == -2 || rotation == 4 {
                                tapLocation.x -= (0.05 + distance)
                            }
                        }
                    }
                }
        )
    }
    
    private func updateModel(_ model: Entity?) {
        if let model = model {
            model.scale *= introduceViewModel.currentIntroduce.scale * 1.25
            model.position.y = introduceViewModel.currentIntroduce.axiosY
            model.position.z = introduceViewModel.currentIntroduce.axiosZ
        }
    }
}


#Preview {
    IntroduceImmersiveView()
        .environmentObject(IntroduceViewModel())
}
