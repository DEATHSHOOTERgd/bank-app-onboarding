//
//  Item.swift
//  bank-app-onboarding
//
//  Created by Giampaolo Delgado Olea on 29/3/26.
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
