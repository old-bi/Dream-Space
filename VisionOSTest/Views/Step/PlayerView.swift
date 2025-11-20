//
//  PlayerView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/7/17.
//

import SwiftUI
import AVKit
import AVFoundation

struct PlayerView: UIViewControllerRepresentable {
    @EnvironmentObject var stepViewModel: StepViewModel
    
    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let controller = AVPlayerViewController()
        controller.player = AVPlayer()
        controller.player?.replaceCurrentItem(with: AVPlayerItem(url: Bundle.main.url(forResource: stepViewModel.currentStep.video, withExtension: "mp4")!))
        return controller
    }
    func updateUIViewController(_ : AVPlayerViewController, context: Context) {
    }
}

struct PlayerViewContainer: View {
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
//        VStack {
//            // 将视频的播放按钮等限定在窗口内，高度设置为0，无填充不影响窗口大小
//            HStack {
//            }
//            .frame(height: 0)
//            PlayerView()
//                .edgesIgnoringSafeArea(.all)
//        }
        VStack {
            PlayerView()
                .frame(height: 520)
        }
    }
}

