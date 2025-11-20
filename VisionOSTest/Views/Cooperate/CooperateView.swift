//
//  CooperateView.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/6/25.
//

import SwiftUI

struct CooperateView: View {
    @State var isCooperate2 = false
    @Environment(\.openWindow) var openWindow
    @Environment(\.dismissWindow) var dismissWindow
    @EnvironmentObject var cooperateViewModel: CooperateViewModel
    
    var body: some View {
        ZStack {
            Image("innerBackground4")
                .resizable()
                .scaledToFill()
                .opacity(0.8)
                .ignoresSafeArea(.all)
            
            Color.gray.opacity(0.4)
                .frame(width: 1150, height: 630)
                .offset(y: -320)
                .cornerRadius(10)
            
            VStack(alignment: .leading, spacing: 20) {
                HStack(spacing: 50) {
                    Text("选择一个易错点来考考你的同伴吧")
                        .font(.system(size: 50, weight: .black))
                    Image("question")
                        .resizable()
                        .frame(width: 200, height: 200)
                }
                .offset(y: -100)
                .padding(.bottom, -130)
                
                VStack {
                    ForEach(0..<3) { i in
                        HStack {
                            Text(cooperates[i].title)
                                .font(.system(size: 25, weight: .black))
                                .lineLimit(2)
                            Spacer()
                            NavigationLink(destination: AnyView(CoooperateStepView(isCooperate3: self.$isCooperate2)
                                .environmentObject(cooperateViewModel))
                                           , isActive: $isCooperate2) {
                                RightArrowView(isCooperate2: $isCooperate2, index: i)
                            }
                        }
                        .padding(.trailing, 100)
                    }
                }
                
                HStack {
                    Image("mistake")
                }
                .padding(.leading, 10)
                .padding(.bottom, 30)
            }
            .padding(.leading, 100)
        }
    }
}

#Preview(windowStyle: .automatic) {
    CooperateView()
        .environmentObject(CooperateViewModel())
}
