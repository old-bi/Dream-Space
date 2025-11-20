//
//  ContentView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/6/24.
//

import SwiftUI

struct ContentView: View {
    @State private var isShowingVolume = false
    
    @Environment(\.openWindow) var openWindow
    @Environment(\.dismissWindow) var dismissWindow
    
    var body: some View {
//        VStack {
//            CharacterView()
//            
//            HStack  {
//                Toggle("查看三维模型", isOn: $isShowingVolume)
//                    .toggleStyle(.button)
//                //监视isShowingVolume的变化，Toggle本身只能根据其来显示值的状态，无法在值被修改时做其他操作
//                    .onChange(of: isShowingVolume) { _, isShowing in
//                        if isShowing {
//                            openWindow(id: "volume")
//                        } else {
//                            dismissWindow(id: "volume")
//                        }
//                    }
//            }
//            .padding()
//        }
//        .padding()
        TabView {
            Text("hello")
                .tabItem {
                    Label("音乐", systemImage: "music.note")
                }
                .tag(0)
            
            Image(systemName: "sun.rain.fill")
                .symbolEffect(.pulse, options: .repeat(3), isActive: true)
                .symbolRenderingMode(.multicolor)
                .tabItem {
                    Label("喜爱", systemImage: "sun.rain.fill")
                        .symbolRenderingMode(.multicolor)
                }
                .tag(1)
        }
        .toolbar {
            ToolbarItemGroup(placement: .bottomOrnament) {
                HStack {
                    Button /*@START_MENU_TOKEN@*/{}/*@END_MENU_TOKEN@*/ label: {
                        Image(systemName: "pause.fill")
                    }
                }
                .padding(.vertical, 8)
            }
        }
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
}

////角色视图，二维
//struct CharacterView: View {
//    var body: some View {
//        let url = URL(string: "https://build.spline.design/KjcMkWIK79QL2lNZhoK0/scene.splineswift")!
//        SplineView(sceneFileURL: url).ignoresSafeArea(.all)
//    }
//}
//
////体积视图，立体
//struct VolumeView: View {
//    var body: some View {
//        let url = URL(string: "https://build.spline.design/KjcMkWIK79QL2lNZhoK0/scene.splineswift")!
//        SplineVolumetricContent(sceneFileURL: url)
//    }
//}
