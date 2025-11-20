//
//  StepViewModel.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/7/13.
//

import SwiftUI

class StepViewModel: ObservableObject {
    @Published var currentStep = steps[0]
}
