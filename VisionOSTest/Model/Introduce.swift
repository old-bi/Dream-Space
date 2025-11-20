//
//  Introduce.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/7/14.
//

import Foundation

struct Introduce: Identifiable, Hashable {
    var id: Int
    var model: String
    var title: String
    var message: String
    var scale: Float = 3
   
    var isRepeat: Bool = false
    var entry: Entry
    var displayModel: String?
    var displayScale: Float = 0.3
    var axiosY: Float = 0
    var axiosZ: Float = -1.2
    var pad: CGFloat = 200
    var descriptionModelName: String?
    // 部件编号及名称
    var components: [String] = []
    // 工具简介
    var descriptions: [String] = []
    // 注意事项
    var attentions: [String] = []
    var rotations: [Int] = []
    var distances: [Double] = []
}

var introduces = [
    Introduce(id: 0, model: "daijuBase1", title: "锯片旋转", message: "坐下！", isRepeat: true, entry: entries[0],displayModel:"daiju",displayScale: 0.5, pad: 300, descriptionModelName: "DescriptionDaiju", components: daijuComponentsList, descriptions: daijuDescriptionsList, attentions: daijuAttentionsList, rotations: daijuRotation, distances: daijuDistance),
    
    Introduce(id: 1, model: "daijuBase2", title: "锯片保护升降", message: "开切！", entry: entries[0],displayModel:"daiju",displayScale: 0.5, pad: 300, descriptionModelName: "DescriptionDaiju", components: daijuComponentsList, descriptions: daijuDescriptionsList, attentions: daijuAttentionsList, rotations: daijuRotation, distances: daijuDistance),
    
    Introduce(id: 2, model: "daijuBase3", title: "台面旋转", message: "开切！",entry: entries[0],displayModel:"daiju",displayScale: 0.5, pad: 300, descriptionModelName: "DescriptionDaiju", components: daijuComponentsList, descriptions: daijuDescriptionsList, attentions: daijuAttentionsList, rotations: daijuRotation, distances: daijuDistance),
    
    Introduce(id: 3, model: "pushaBase", title: "圆盘旋转", message: "开切！", scale:4,entry: entries[0],displayModel:"pusha",displayScale:0.5, pad: 300, descriptionModelName: "DescriptionPusha", components: pushaComponentsList, descriptions: pushaDescriptionsList, attentions: pushaAttentionsList, rotations: pushaRotation, distances: pushaDistance),
    
    Introduce(id: 4, model: "taijuBase1", title: "锯片旋转", message: "开切！", scale: 4, entry: entries[0],displayModel:"taiju",displayScale:0.8, descriptionModelName: "DescriptionTaiju", components: taijuComponentsList, descriptions: taijuDescriptionsList, attentions: taijuAttentionsList, rotations: taijuRotation, distances: taijuDistance),
    
    Introduce(id: 5, model: "taijuBase2", title: "锯片升降", message: "开切！", scale: 4,entry: entries[0],displayModel:"taiju",displayScale:0.8, descriptionModelName: "DescriptionTaiju", components: taijuComponentsList, descriptions: taijuDescriptionsList, attentions: taijuAttentionsList, rotations: taijuRotation, distances: taijuDistance),
    
    Introduce(id: 6, model: "taijuBase3", title: "锯片角度旋转", message: "开切！", scale: 4,entry: entries[0],displayModel:"taiju",displayScale:0.8, descriptionModelName: "DescriptionTaiju", components: taijuComponentsList, descriptions: taijuDescriptionsList, attentions: taijuAttentionsList, rotations: taijuRotation, distances: taijuDistance),
    
    Introduce(id: 7, model: "kuandaiBase", title: "台面升降", message: "开切！", entry: entries[0],displayModel:"kuandai",displayScale:0.5, descriptionModelName: "DescriptionKuandai", components: kuandaiComponentsList, descriptions: kuandaiDescriptionsList, attentions: kuandaiAttentionsList, rotations: kuandaiRotation, distances: kuandaiDistance),
    
    Introduce(id: 8, model: "xichuangBase", title: "开始雕刻", message: "开切！",scale: 3.5, entry: entries[0],displayModel:"xichuang",displayScale:0.5, descriptionModelName: "DescriptionXichuang", components: xichuangComponentsList, descriptions: xichuangDescriptionsList, attentions: xichuangAttentionsList, rotations: xichuangRotation, distances: xichuangDistance)
]
