//
//  IntroduceViewModel.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/7/14.
//

import SwiftUI

class IntroduceViewModel: ObservableObject {
    @Published var currentIndex = 0
    @Published var isDescription: Bool = false
    @Published var currentIntroduce = introduces[0]
    @Published var reloadToggle: Bool = false
    @Published var selectedIndex: Int = 0
    @Published var isSelected: Bool = false
    @Published var isDescriptionOpened = false
}
