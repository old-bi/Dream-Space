//
//  ChairView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/6/30.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct ChairView: View {
    // 获取本地文件的路径
    private let localURL: URL? = Bundle.main.url(forResource: "chair", withExtension: "usdz")
    
    var body: some View {
        VStack {
            if let url = localURL {
                Model3D(url: url) { model in
                    model
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 400, height: 400)
                } placeholder: {
                    ProgressView()
                }
            } else {
                Text("Model not found")
            }
        }
        .padding()
    }
}

#Preview(windowStyle: .plain) {
    ChairView()
}
