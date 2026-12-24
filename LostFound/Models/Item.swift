//
//  Item.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.
//

import Foundation
import SwiftData

@Model final class Item {
    var title: String
    var details: String
    var locations: String
    var type: ItemType
    var date: Date
    var isResolved: Bool
    var photoData: Data?
    init(
        title: String,
        details: String,
        locations: String,
        type: ItemType,
        date: Date,
        isResolved: Bool,
        photoData: Data?
    ) {
        self.title = title
        self.details = details
        self.locations = locations
        self.type = type
        self.date = .now
        self.isResolved = false
        self.photoData = nil
    }
}
