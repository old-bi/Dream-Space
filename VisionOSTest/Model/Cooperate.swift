//
//  Mistake.swift
//  VisionOSTest
//
//  Created by oldBi on 2024/7/18.
//

import Foundation

struct Cooperate : Identifiable{
    var id: Int
    var title: String
    var model: String
    var scale: Float
    var axiosY: Float
    var axiosZ: Float
    var chooseModel: [String]
    var chooseScale: Float = 1
    var chooseName: [String]
    var ans: Int
    var question: String
    var message: String
}
var cooperates = [
//    Cooperate(id: 0, title: "台锯切割45度横切木块", model:"chair",scale: 0, axiosY: 0, axiosZ: -1,chooseModel: ["","","",""],chooseName: ["","","",""]),
    Cooperate(id: 0, title: "木块45度横切需要将断出的那部分放在锯片倾斜方向，否则会反弹从而有危险", model:"yicuo1",scale: 4, axiosY: 0, axiosZ: -1,chooseModel: ["yicuo1protection","yicuo1saw","yicuo1wheel","yicuo1guide"],chooseName: ["保护壳","锯片","锯片倾斜摇杆","靠山",],ans: 1,question:"在使用台锯切割木块的过程中出现了错误的地方，你知道错在哪里吗？", message: "在进行木块的45度切割时，断开的部分应放在锯片倾斜方向上，以防反弹造成伤害或设备损坏。正确处理可有效减少意外风险，确保操作安全。"),
    Cooperate(id: 1, title: "带锯锯片崩断时应该急停", model:"yicuo2",scale: 4, axiosY: 0, axiosZ: -1,chooseModel: ["yicuo2jiaota","yicuo2protect","yicuo2wheel","yicuo2mukuai"],chooseName: ["脚踏","保护壳","锯片上下摇杆","木块"],ans: 0,question:"在使用带锯切割时，锯片出现崩断，你知道改操作哪个零件来保证你的安全吗？", message: "锯片崩断时，操作者应立即踩住脚踏以降低转速，防止进一步伤害。接着，迅速找到并点击关闭按钮停止设备运转。这些措施能有效保护操作者和设备的安全，确保工作场所安全。"),
    Cooperate(id: 2, title: "不能够将钻头过于往下撞击机床，这可能会损坏机械，须谨慎调节z轴高度", model:"yicuo3",scale: 4, axiosY: 0, axiosZ: -1,chooseModel: ["yicuo3x","yicuo3z","yicuo3mukuai","yicuo3y"],chooseName: ["x轴","z轴","木块","y轴"],ans: 1,question:"在使用数控铣床雕刻木椅零件的过程中出现了错误的地方，你知道错在哪里吗？", message:"在操作数控铣床时，正确调节Z轴高度至关重要，以避免机械损坏和安全风险。Z轴控制铣刀的垂直移动，决定加工深度和精度。过度撞击机床可能导致零部件损坏、影响设备性能和操作人员安全。")
]
