//
//  btnBackground.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/10/16.
//

import SwiftUI
import RealityKit

func btnBackground() -> some View {
    return AnyView(
        Model3D(named: "btnBg") { obj in
            obj
                .model?.resizable()
                .scaledToFit()
                .frame(width: 130, height: 130)
        }
    )
}
