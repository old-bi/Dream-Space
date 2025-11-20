//
//  TopArrowView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/7/23.
//

import SwiftUI

struct DirectionArrowView: View {
    var image: String
    var text: String
    @Binding var stateValue: Bool
    
    var body: some View {
        Button(action: {
            withAnimation {
                self.stateValue.toggle()
            }
        }) {
            HStack {
                Image(systemName: self.image)
                    .resizable()
                    .frame(width: 50, height: 50)
                    .foregroundColor(.white)
                
                Text(self.text)
                    .padding(.trailing, 20)
                    .font(.system(size: 20, weight: .black))
            }
            .background(
                LinearGradient(gradient: Gradient(colors: [Color.orange, Color.red]), startPoint: .topLeading, endPoint: .bottomTrailing)
            )
            .cornerRadius(25)
            .shadow(color: .gray, radius: 10, x: 0, y: 5)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    DirectionArrowView(image: "arrow.up.circle.fill", text: "返回顶部", stateValue: .constant(true))
}

