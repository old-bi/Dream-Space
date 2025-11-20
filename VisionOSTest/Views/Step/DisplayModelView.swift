//
//  DisplayModelView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/7/14.
//

import SwiftUI
import RealityKit

struct DisplayModelView: View {
    @EnvironmentObject var stepViewModel: StepViewModel
    
    var body: some View {
        ZStack{
            LinearGradient(colors: [Color(#colorLiteral(red: 0.8282077909, green: 0.6478456259, blue: 0.4741060734, alpha: 1)), Color(#colorLiteral(red: 0.9850190282, green: 0.8622103333, blue: 0.6890435219, alpha: 1)), Color(#colorLiteral(red: 0.6866657734, green: 0.6619029045, blue: 0.6450853348, alpha: 1))], startPoint: .top, endPoint: .bottom)
                .frame(width: 800,height: 800)
                .cornerRadius(120)
                .offset(x:40)
          
            HStack {
                Spacer()
                VStack {
                    Model3D(named: stepViewModel.currentStep.displayModel ?? stepViewModel.currentStep.model) { chair in
                        chair
                            .model?.resizable()
                            .scaledToFit()
                            .frame(width: 300, height: 300)
                            .scaleEffect(CGFloat(stepViewModel.currentStep.displayScale * 2.5))
                            .phaseAnimator([false, true]) { model, rotateXYZ in
                                model.rotation3DEffect(.degrees(rotateXYZ ? 720 : 0), axis: (x: 0, y: 0, z: 0))
                            }
                    }
                    .offset(z: 50)
                    .padding(50)
                    
                    VStack {
                        Text(stepViewModel.currentStep.title)
                            .font(.system(size: 50, weight: .black))
                    }
                    .padding(20)
                }
                .padding(.leading, 200)
                .padding(.trailing, 100)
                .edgesIgnoringSafeArea(.all)
                .frame(width: 1000)
                Spacer()
            }
        }
    }

}

#Preview(windowStyle: .automatic) {
    DisplayModelView()
        .environmentObject(StepViewModel())
}
