//
//  EntryDetailView.swift
//  VisionOSTest
//
//  Created by Tao on 2024/7/19.
//

//工具简介部分
import SwiftUI

struct EntryDetailView: View {
    var entry: Entry
    var fieldToDisplay: String
    
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var introduceViewModel: IntroduceViewModel
    
    var body: some View {
        VStack {
            ScrollView {
                VStack {
                    if fieldToDisplay == "description" {
                        Text("        \(entry.description)") // 添加缩进空格并拼接描述文本
                            .multilineTextAlignment(.leading)
                            .font(.system(size: 40, weight: .medium))
                            .padding(.top, 45) // 添加顶部内边距
                    } else if fieldToDisplay == "functional" {
                        Text("\(entry.functional)")
                            .font(.system(size: 40, weight: .medium))
                            .padding(.top, 45)// 添加顶部内边距
                    }
                }
                .padding(.horizontal, 50)
                .background(Color.clear) // 设置背景为透明
                .cornerRadius(10)
                .padding(.top, 30) // 添加一些顶部内边距
                .padding(.bottom, 60)
            }
            .frame(maxHeight: .infinity) // 使ScrollView占据尽可能多的空间
        }
        .onAppear {
            introduceViewModel.isDescription = true
            introduceViewModel.reloadToggle.toggle()
        }
        .onDisappear {
            introduceViewModel.isDescription = false
            introduceViewModel.reloadToggle.toggle()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(VisualEffectBlur(blurStyle: .systemMaterial)) // 添加模糊效果
        .edgesIgnoringSafeArea(.all)
        .navigationBarHidden(true) // 隐藏导航栏
        .overlay(
            VStack {
                HStack {
                    Spacer()
                    Button(action: {
                        self.presentationMode.wrappedValue.dismiss()
                    }) {
                        Image("cuo")
                            .resizable()
                            .frame(width: 250, height: 250)
                    }
                    .frame(width: 33.3, height: 33.3)
                    .padding(.top, 16.7)
                    .padding(.trailing, 35)
                    .offset(y:20)
                    .buttonStyle(.plain)
                }
                Spacer()
            }
        )
    }
}

struct VisualEffectBlur: UIViewRepresentable {
    var blurStyle: UIBlurEffect.Style
    func makeUIView(context: Context) -> UIVisualEffectView {
        return UIVisualEffectView(effect: UIBlurEffect(style: blurStyle))
    }

    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {
        uiView.effect = UIBlurEffect(style: blurStyle)
    }
}

#Preview {
    EntryDetailView(entry: entries[0], fieldToDisplay: "functional")
}
