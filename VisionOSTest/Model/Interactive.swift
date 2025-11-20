//
//  Interactive.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/8/13.
//

import Foundation

struct Interactive: Identifiable, Hashable {
    var id: Int
    var model: String
    var isDragSuccess: Bool
    var isColliderSuccess: Bool
    // 不希望碰撞的物体名
    var notExceptCollider: String?
    // 是否与不期望碰撞的物体撞到
    var isColliderFailed: Bool = false
    var obj: String
    var collider: String
    var clickObj: String
    var animationComponent: String
    // 动画在拖动时播放或者只在碰撞时播放
    var animationAlwaysPlay: Bool
    // 是否需要记录拖动时长
    var needRecordDragTime: Bool
    // 拖动时长
    var dragTime: Double
    var dragError: String
    var colliderError: String
    // 正确解释
    var explain: String
    // 不能在数组中的方向上拖动
    var directions: [String]
    // 是否有拖动判定
    var hasDragDetermine: Bool
    // 是否有碰撞判定（这里指终点判定）
    var hasColliderDetermine: Bool
    //正确操作图片
    var correctPictureList:String
    //失败操作图片
    var wrongPictureList: String
    //操作介绍
    var operationIntroduceList: String
    
    var isDo: Bool = false
    var jqScale:  Float
    
    var animationAfterColliderObj: String
    var needRotation: Bool = false
}

var interactives = [
    Interactive(id: 0, model: "drag1", isDragSuccess: false, isColliderSuccess: false, obj: "wood", collider: "wood", clickObj: "", animationComponent: "saw", animationAlwaysPlay: true, needRecordDragTime: true, dragTime: 2, dragError: "温馨提示：使用台锯切割木块的时间太短了，请慢慢切割～", colliderError: "", explain: "使用台锯锯割时，需要缓慢的进行切割，注意使用安全！", directions: ["y", "x"], hasDragDetermine: true, hasColliderDetermine: true, correctPictureList: "drag1true", wrongPictureList: "tjqgfalse", operationIntroduceList: "进行台锯切割操作，请拖动木块进行切割操作，直至工作台末端", jqScale: 4.65, animationAfterColliderObj: "Root"),
    
    Interactive(id: 1, model: "drag2", isDragSuccess: false, isColliderSuccess: true, obj: "wood", collider: "wood", clickObj: "", animationComponent: "", animationAlwaysPlay: false, needRecordDragTime: true, dragTime: 2, dragError: "温馨提示：使用砂光机打磨粗糙面，将木块旋转打磨粗糙面，须打磨光滑即打磨时间长一些！", colliderError: "", explain: "使用砂光机打磨粗糙面，需要打磨时间充足，使得木板更加光滑。", directions: ["x", "y"], hasDragDetermine: true, hasColliderDetermine: false, correctPictureList: "drag2true", wrongPictureList: "dmdmfalse", operationIntroduceList: "进行砂光机打磨操作，打磨木块粗糙面，直至光滑为止。", jqScale: 4.5, animationAfterColliderObj: "Root", needRotation: true),
    
    Interactive(id: 2, model: "drag3", isDragSuccess: true, isColliderSuccess: false, notExceptCollider: "wooddust", obj: "wood", collider: "collider", clickObj: "wooddust", animationComponent: "none", animationAlwaysPlay: false, needRecordDragTime: false, dragTime: 0, dragError: "", colliderError: "温馨提示：使用带锯切割前，需要察看一下桌台是否干净，以免出现安全问题。", explain: "使用带锯切割前，要认真检查锯割台面，以防止锯割时出现木屑与木块碰撞而导致的安全问题！", directions: ["x", "y"], hasDragDetermine: false, hasColliderDetermine: true, correctPictureList: "drag3true", wrongPictureList: "djqgfalse", operationIntroduceList: "进行带锯切割操作，使用带锯切割出圆盘，请拖动木块进行切割操作。", jqScale: 4.5, animationAfterColliderObj: "Root"),
]
