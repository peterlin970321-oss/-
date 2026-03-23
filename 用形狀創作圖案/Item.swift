//
//  Item.swift
//  用形狀創作圖案
//
//  Created by 林佳諒 on 2026/3/23.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
