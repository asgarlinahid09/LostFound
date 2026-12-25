//
//  ItemType.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.
//

enum ItemType: String, CaseIterable, Codable {
    case lost
    case found

    var title: String {
        switch self {
        case .lost: "Lost"
        case .found: "Found"
        }
    }
}
