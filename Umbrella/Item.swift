//
//  Item.swift
//  Umbrella
//
//  Created by Vikas Saini on 2026-04-17.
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
