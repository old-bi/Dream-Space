//
//  OperationMessageView.swift
//  VisionOSTest
//
//  Created by Tao on 2024/10/8.
//

import SwiftUI
import RealityKit

struct OperationMessageView: View {
    @EnvironmentObject var interactiveViewModel: InteractiveViewModel

    var body: some View {
        VStack(spacing: 30) {
            headerView
            Spacer()
            contentView
        }
        .padding(.top, 100)
        .padding(.bottom, 200)
    }

    private var headerView: some View {
        ZStack {
            LinearGradient(colors: [Color(#colorLiteral(red: 0.518, green: 0.387, blue: 0.337, alpha: 1)),
                                     Color(#colorLiteral(red: 0.846, green: 0.733, blue: 0.626, alpha: 1))],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .frame(width: 900, height: 170)
                .cornerRadius(50)
                .opacity(0.8)
                .glassBackgroundEffect()
            
            Text(interactiveViewModel.currentInteractive.operationIntroduceList)
                .font(.system(size: 50, weight: .medium))
                .multilineTextAlignment(.center)
                .padding()
        }
        .frame(width: 900)
    }

    private var contentView: some View {
        ZStack {
            LinearGradient(colors: [Color(#colorLiteral(red: 0.518, green: 0.387, blue: 0.337, alpha: 1)),
                                     Color(#colorLiteral(red: 0.846, green: 0.733, blue: 0.626, alpha: 1)),
                                     Color(#colorLiteral(red: 0.518, green: 0.387, blue: 0.337, alpha: 1))],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .frame(width: 650, height: 350)
                .cornerRadius(50)
                .glassBackgroundEffect()

            HStack(spacing: 40) {
                Text("成品")
                    .font(.system(size: 50, weight: .medium))
                    .frame(width: 150)
                
                Model3D(named: "finalObj") { obj in
                    obj
                        .model?.resizable()
                        .scaledToFit()
                        .frame(width: 255, height: 255)
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

#Preview(windowStyle: .automatic) {
    OperationMessageView()
        .environmentObject(InteractiveViewModel())
}
