//
//  Item.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var title: String
    var details: String
    var location: String
    var type: ItemType
    var date: Date
    var isResolved: Bool
    @Attribute(.externalStorage) var photoData: Data?

    init(
        title: String,
        details: String,
        location: String,
        type: ItemType,
        date: Date = .now,
        isResolved: Bool = false,
        photoData: Data? = nil
    ) {
        self.title = title
        self.details = details
        self.location = location
        self.type = type
        self.date = date
        self.isResolved = isResolved
        self.photoData = photoData
    }
}
