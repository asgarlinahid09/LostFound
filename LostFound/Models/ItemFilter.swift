//
//  ItemFilter.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


enum ItemFilter: String, CaseIterable, Identifiable {
    case all
    case lost
    case found

    var id: String { rawValue }

    var title: String {
        switch self {
        case .all: "All"
        case .lost: "Lost"
        case .found: "Found"
        }
    }

    var type: ItemType? {
        switch self {
        case .all: nil
        case .lost: .lost
        case .found: .found
        }
    }
}
