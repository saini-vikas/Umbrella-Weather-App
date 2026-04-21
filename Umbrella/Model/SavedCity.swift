//
//  SavedCity.swift
//  Umbrella
//
//  Created by Vikas Saini on 2026-04-21.
//

import Foundation
import SwiftData

@Model
class SavedCity {
    @Attribute(.unique) var name: String
    var timestamp: Date
    
    init(name: String) {
        self.name = name
        self.timestamp = Date()
    }
}
