//
//  convertStringToNumber.swift
//  VisionOSTest
//
//  Created by 牟好好 on 2024/9/11.
//

import SwiftUI

func convertStringToNumber(_ str: String) -> Int? {
    // 使用正则表达式匹配字符串中带下划线的数字
    let pattern = "_(\\d+)"
    if let regex = try? NSRegularExpression(pattern: pattern),
       let match = regex.firstMatch(in: str, options: [], range: NSRange(location: 0, length: str.utf16.count)) {
        
        if let range = Range(match.range(at: 1), in: str), let number = Int(str[range]) {
            // 将提取的数字减 1 后返回
            return number - 1
        }
    }
    return nil
}
