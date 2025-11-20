//
//  InteractiveViewModel.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/8/13.
//

import SwiftUI

class InteractiveViewModel: ObservableObject {
    @Published var currentIndex = 0
    @Published var reloadToggle: Bool = false
    @Published var currentInteractive: Interactive = interactives[0]
    @Published var errorText: String = ""
    @Published var rotationNum = 0
    
    // 拖动时长满足要求，碰撞到目标区域，未与不期望物体相撞视作成功
    var isSuccess: Bool {
        return currentInteractive.isDragSuccess && currentInteractive.isColliderSuccess && !currentInteractive.isColliderFailed
    }
}

