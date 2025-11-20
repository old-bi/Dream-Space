//
//  Step.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/7/13.
//

import Foundation

struct Step: Identifiable, Hashable {
    var id: Int
    var model: String
    var title: String
    var message: String
    var scale: Float
    //y,z位置偏移量
    var axiosY: Float
    var axiosZ: Float
    // 切割好的木块的模型名
    var displayModel: String?
    var displayScale: Float = 0.3
    var video: String = "daiju"
    var stepList: [String] = []
    var prepareList: [String] = []
}

//所有步骤的集合
var steps = [
    Step(id: 0, model: "bandsaw1", title: "带锯切割木块", message: "开切！", scale: 4, axiosY: 0, axiosZ: -1, displayModel: "ymqgh", displayScale: 0.5, video: "daiju", stepList: daijuStepList, prepareList: daijuPrepareList),
    Step(id: 1, model: "打磨立方体木块", title: "砂光机打磨木块", message: "打磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "打磨木块的模型", displayScale: 0.5, video: "pusha", stepList: ptsgjStepList, prepareList: ptsgjPrepareList),
    Step(id: 2, model: "切割立方体木材", title: "台锯切割木块", message: "切割！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "切割木材的模型", displayScale: 0.5, video: "taiju", stepList: taijuStepList, prepareList: taijuPrepareList),
    Step(id: 3, model: "widebeltsander", title: "宽带打磨木块", message: "开磨！", scale: 4, axiosY: 0, axiosZ: -1, displayModel: "mbdmh", displayScale: 0.5, video: "kuandai", stepList: kdsgjStepList, prepareList: kdsgjPrepareList),
    Step(id: 4, model: "bandsaw2ht", title: "带锯切割后腿", message: "开磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "qghht", video: "daiju", stepList: daijuStepList, prepareList: daijuPrepareList),
    Step(id: 5, model: "bandsaw2qt", title: "带锯切割前腿", message: "开磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "qghqt", video: "daiju", stepList: daijuStepList, prepareList: daijuPrepareList),
    Step(id: 6, model: "bandsaw2kb", title: "带锯切割靠背", message: "开磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "qghkb", video: "daiju", stepList: daijuStepList, prepareList: daijuPrepareList),
    Step(id: 7, model: "bandsaw2zc", title: "带锯切割支撑", message: "开磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "qghzc", video: "daiju", stepList: daijuStepList, prepareList: daijuPrepareList),
    Step(id: 8, model: "bandsaw2yp", title: "带锯切割圆盘", message: "开磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "qghyp", video: "daiju", stepList: daijuStepList, prepareList: daijuPrepareList),
    Step(id: 9, model: "cmc1ht", title: "铣床雕刻后腿", message: "开刻！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "dkhht", video: "xichuang", stepList: skxcStepList, prepareList: skxcPrepareList),
    Step(id: 10, model: "cmc1qt", title: "铣床雕刻前腿", message: "开刻！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "dkhqt", video: "xichuang", stepList: skxcStepList, prepareList: skxcPrepareList),
    Step(id: 11, model: "cmc1kb", title: "铣床雕刻靠背", message: "开刻！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "dkhkb", video: "xichuang", stepList: skxcStepList, prepareList: skxcPrepareList),
    Step(id: 12, model: "cmc1zc", title: "铣床雕刻支撑", message: "开刻！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "dkhzc", video: "xichuang", stepList: skxcStepList, prepareList: skxcPrepareList),
    Step(id: 13, model: "cmc1yp", title: "铣床雕刻圆盘", message: "开刻！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "dkhyp", video: "xichuang", stepList: skxcStepList, prepareList: skxcPrepareList),
    Step(id: 14, model: "打磨椅子后腿", title: "砂光机打磨后腿", message: "打磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "打磨椅子后腿的模型", video: "pusha", stepList: ptsgjStepList, prepareList: ptsgjPrepareList),
    Step(id: 15, model: "打磨椅子前腿", title: "砂光机打磨前腿", message: "打磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "打磨椅子前腿的模型", video: "pusha", stepList: ptsgjStepList, prepareList: ptsgjPrepareList),
    Step(id: 16, model: "打磨椅子靠背", title: "砂光机打磨靠背", message: "打磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "打磨椅子靠背的模型", video: "pusha", stepList: ptsgjStepList, prepareList: ptsgjPrepareList),
    Step(id: 17, model: "打磨椅子圆板", title: "砂光机打磨圆盘", message: "打磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "打磨椅子圆板的模型", video: "pusha", stepList: ptsgjStepList, prepareList: ptsgjPrepareList),
    Step(id: 18, model: "打磨椅子支撑", title: "砂光机打磨支撑", message: "打磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "打磨椅子支撑的模型", video: "pusha", stepList: ptsgjStepList, prepareList: ptsgjPrepareList),
    Step(id: 19, model: "yzhc", title: "椅子合成", message: "打磨！", scale: 1, axiosY: 0, axiosZ: -1, displayModel: "chair", displayScale: 0.5),
]
