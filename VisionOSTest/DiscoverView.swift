//
//  DiscoverView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/6/25.
//

import SwiftUI

struct DiscoverView: View {
    @Environment(\.dismissWindow) var dissmissWindow
    
    var body: some View {
        VStack {
            Text("探索")
            Button(action: {
                dissmissWindow(id: "discover")
            }, label: {
                Text("关闭")
            })
        }
    }
}

#Preview(windowStyle: .automatic) {
    DiscoverView()
}
