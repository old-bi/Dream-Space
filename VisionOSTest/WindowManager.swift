//
//  WindowManager.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/6/25.
//

import SwiftUI

struct WindowManager {
    static var volumeWindow: some Scene {
        WindowGroup(id: "discover") {
            DiscoverView()
        }
        .windowStyle(.volumetric)
        .defaultSize(width: 1, height: 1, depth: 0.3, in: .meters)
    }
}
