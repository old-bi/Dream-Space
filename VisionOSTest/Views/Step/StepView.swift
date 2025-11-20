import SwiftUI
import RealityKit
import RealityKitContent

struct StepView: View {
    @State var stepIndex: Int = 0
    @EnvironmentObject var stepViewModel: StepViewModel
    
    @Environment(\.openWindow) var openWindow
    @Environment(\.dismissWindow) var dismissWindow
    
    // 回看功能
    @State private var selectedStep = steps[0]
    @State private var imageList: [String] = []
    @State private var selectedItem = 0
    
    // 按钮变大变小
    @State private var prepareButtonScale: CGFloat = 1.0
    @State private var stepButtonScale: CGFloat = 1.0
    @State private var attentionButtonScale: CGFloat = 1.0
    @State private var videoButtonScale: CGFloat = 1.0
    @State private var leftButtonScale: CGFloat = 1.0
    @State private var rightButtonScale: CGFloat = 1.0
    
    // 箭头动画状态
    @State private var leftArrowOffset: CGFloat = 0
    @State private var rightArrowOffset: CGFloat = 0
    @State private var leftArrowVisible: Bool = true
    @State private var rightArrowVisible: Bool = true
    // 箭头指示位置
    @State private var selectedBtnIndex: Int = 0
    
    // 按钮回弹动画
    @State private var isPreviousBtnClicked: Bool = false
    @State private var isNextBtnClicked: Bool = false
    
    // 按钮动画
    func animateButton(scale: Binding<CGFloat>) {
        withAnimation(.easeInOut(duration: 0.2)) {
            scale.wrappedValue = 1.2
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            withAnimation(.easeInOut(duration: 0.2)) {
                scale.wrappedValue = 1.0
            }
        }
    }
    
    // 为箭头移动和消失设置动画的功能
    func animateArrow(left: Bool) {
        if left {
            withAnimation(.easeInOut(duration: 0.5)) {
                leftArrowOffset = -60
                leftArrowVisible = false
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.55) {
                leftArrowOffset = 0
                leftArrowVisible = true
            }
        } else {
            withAnimation(.easeInOut(duration: 0.5)) {
                rightArrowOffset = 60
                rightArrowVisible = false
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.55) {
                rightArrowOffset = 0
                rightArrowVisible = true
            }
        }
    }
    
    var body: some View {
        ZStack {
            Image("innerBackground2")
                .resizable()
                .scaledToFill()
                .opacity(0.8)
                .ignoresSafeArea(.all)
            
            HStack {
                VStack(alignment:.center, spacing: 10) {
                    ScrollView(.vertical, showsIndicators: false) {
                        if selectedBtnIndex != 2 {
                            LazyVGrid(columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ]) {
                                ForEach(imageList, id: \.self) { imageName in
                                    Image(imageName)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 440, height: 280)
                                        .cornerRadius(15)
                                        .clipped()
                                        .padding(10)
                                }
                            }
                            .padding()
                        } else {
                            PlayerViewContainer()
                        }
                    }
                    .background(Color.white.opacity(0.3))
                    //.glassBackgroundEffect()
                    .cornerRadius(70)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .padding(.trailing)
                    .padding(.top)
                    
                    HStack(spacing: 280) {
                        ForEach(0..<3) { index in
                            Image(systemName: "arrowtriangle.down.fill")
                                .font(.system(size: 30))
                                .opacity(selectedBtnIndex == index ? 0.8 : 0)
                                .foregroundStyle(LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom))
                                .offset(x: 185)
                                .animation(.spring, value: selectedBtnIndex)
                        }
                        Spacer(minLength: 100)
                    }
                    .padding(.top, -12)
                    
                    HStack(spacing: 100) {
                        Button(action: {
                            imageList = stepViewModel.currentStep.prepareList
                            animateButton(scale: $prepareButtonScale)
                            selectedBtnIndex = 0
                        }, label: {
                            Text("准备工作")
                                .font(.system(size: 33, weight: .bold))
                                .frame(maxWidth: 160, minHeight: 70)
                                .cornerRadius(10)
                                .padding(.horizontal)
                                .scaleEffect(prepareButtonScale)
                        })
                        .buttonStyle(Button1Style())
                        .background(Color.orange.opacity(0.5))
                        .cornerRadius(10)
                        
                        Button(action: {
                            imageList = stepViewModel.currentStep.stepList
                            animateButton(scale: $stepButtonScale)
                            selectedBtnIndex = 1
                        }, label: {
                            Text("操作步骤")
                                .font(.system(size: 33, weight: .bold))
                                .frame(maxWidth: 160, minHeight: 70)
                                .cornerRadius(10)
                                .padding(.horizontal)
                                .scaleEffect(stepButtonScale)
                        })
                        .buttonStyle(Button1Style())
                        .background(Color.orange.opacity(0.5))
                        .cornerRadius(10)
                        
                        Button(action: {
                            //openWindow(id: "video")
                            animateButton(scale: $videoButtonScale)
                            selectedBtnIndex = 2
                        }, label: {
                            Text("演示视频")
                                .font(.system(size: 33, weight: .bold))
                                .frame(maxWidth: 160, minHeight: 70)
                                .cornerRadius(10)
                                .padding(.horizontal)
                                .scaleEffect(videoButtonScale)
                        })
                        .buttonStyle(Button1Style())
                        .background(Color.orange.opacity(0.5))
                        .cornerRadius(10)
                    } // 控制3个按钮的VStacK
                    .padding(.vertical, 0)
                } // Vstack
                .onAppear {
                    selectedStep = stepViewModel.currentStep
                    stepIndex = steps.firstIndex(of: selectedStep) ?? 0
                    imageList = stepViewModel.currentStep.prepareList // 初始化时设置为准备工作按钮的内容
                    selectedItem = stepIndex
                }
            } // HStack
            .frame(maxWidth: 1000, maxHeight: 600)
            .ornament(attachmentAnchor: .scene(.leading), ornament: {
                HStack{
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(spacing: 0) {
                            ForEach(steps.indices, id: \.self) { index in
                                HStack {
                                    Button {
                                        stepIndex = index
                                        selectedStep = steps[stepIndex]
                                        selectedBtnIndex = 0
                                        stepViewModel.currentStep = selectedStep
                                        imageList = stepViewModel.currentStep.prepareList
                                        selectedItem = index
                                    } label: {
                                        Text(steps[index].title)
                                            .font(.system(size: 30))
                                            .padding(.horizontal)
                                            .padding(.vertical, 5)
                                    }.buttonStyle(.plain)
                                        .background(selectedItem == index ? Color(#colorLiteral(red: 0.7469782615, green: 0.511431396, blue: 0.3495364785, alpha: 1)) : .clear)
                                        .buttonBorderShape(.roundedRectangle)
                                        .cornerRadius(12)
                                }
                            }.padding()
                        }
                        .padding()
                    }
                    .frame(height: 700)
                    .background(LinearGradient(colors: [Color(#colorLiteral(red: 0.8282077909, green: 0.6478456259, blue: 0.4741060734, alpha: 1)), Color(#colorLiteral(red: 0.9850190282, green: 0.8622103333, blue: 0.6890435219, alpha: 1)), Color(#colorLiteral(red: 0.6866657734, green: 0.6619029045, blue: 0.6450853348, alpha: 1))], startPoint: .top, endPoint: .bottom) )
                    .glassBackgroundEffect()
                    .rotation3DEffect(.degrees(30), axis: .y)
                    
                    Spacer(minLength: 300)
                }//HStcak
                .offset(z: 100)
            })//左侧延展屏
            .ornament(attachmentAnchor: .scene(.trailing)) {
                HStack{
                    Spacer(minLength: 700)
                    VStack{
                        DisplayModelView().offset(x:-50)
                    }
                    .frame(width: 700,height: 750)
                    .glassBackgroundEffect()
                    .rotation3DEffect(.degrees(-30), axis: .y)
                }
                .offset(z: 200)
            }//右侧延展屏
            .ornament(attachmentAnchor: .scene(.bottom)) {
                VStack {
                    Spacer(minLength: 200)
                    HStack {
                        ZStack {
                            btnBackground()
                            
                            Model3D(named: "previousBtnMain") { btn in
                                btn
                                    .model?.resizable()
                                    .scaledToFit()
                                    .frame(width: 100, height: 100)
                                    .gesture(
                                        TapGesture()
                                            .onEnded({ _ in
                                                if stepIndex > 0 && !isPreviousBtnClicked {
                                                    stepIndex -= 1
                                                    selectedItem = stepIndex
                                                    selectedBtnIndex = 0
                                                    selectedStep = steps[stepIndex]
                                                    stepViewModel.currentStep = selectedStep
                                                    imageList = stepViewModel.currentStep.prepareList
                                                    isPreviousBtnClicked = true
                                                    DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 0.3) {
                                                        isPreviousBtnClicked = false
                                                    }
                                                }
                                            })
                                    )
                            }
                            .offset(z: isPreviousBtnClicked ? -20 : 0)
                        }
                        
                        Spacer(minLength: 300)
                        
                        ZStack {
                            btnBackground()
                            
                            Model3D(named: "nextBtnMain") { btn in
                                btn
                                    .model?.resizable()
                                    .scaledToFit()
                                    .frame(width: 100, height: 100)
                                    .gesture(
                                        TapGesture()
                                            .onEnded({ _ in
                                                if stepIndex < steps.count - 1 && !isNextBtnClicked  {
                                                    stepIndex += 1
                                                    selectedItem = stepIndex
                                                    selectedBtnIndex = 0
                                                    selectedStep = steps[stepIndex]
                                                    stepViewModel.currentStep = selectedStep
                                                    imageList = stepViewModel.currentStep.prepareList
                                                    isNextBtnClicked = true
                                                    DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 0.3) {
                                                        isNextBtnClicked = false
                                                    }
                                                }
                                            })
                                    )
                            }
                            .offset(z: isNextBtnClicked ? -20 : 0)
                        }
                    }
                    .padding(.all, 20)
                }
                .rotation3DEffect(.degrees(30), axis: .x)
            }//底部button
        }
    }
}

#Preview(windowStyle: .automatic) {
    StepView()
        .environmentObject(StepViewModel())
}
