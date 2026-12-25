//
//  PreviewData.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


#if DEBUG
import Foundation
import SwiftData

enum PreviewData {
    static let items: [Item] = [
        Item(
            title: "AirPods",
            details: "White AirPods Pro case, small scratch on the back.",
            location: "Baku, 28 May",
            type: .lost,
            date: .now.addingTimeInterval(-2 * 3600)
        ),
        Item(
            title: "Black Wallet",
            details: "Leather wallet with a few cards inside.",
            location: "University",
            type: .found,
            date: .now.addingTimeInterval(-24 * 3600)
        ),
        Item(
            title: "Student ID card",
            details: "Blue student card in a plastic cover.",
            location: "Metro 28 May",
            type: .lost,
            date: .now.addingTimeInterval(-2 * 24 * 3600)
        ),
        Item(
            title: "Umbrella",
            details: "Black folding umbrella.",
            location: "Library",
            type: .found,
            date: .now.addingTimeInterval(-3 * 24 * 3600),
            isResolved: true
        )
    ]

    static let container: ModelContainer = {
        do {
            let container = try ModelContainer(
                for: Item.self,
                configurations: ModelConfiguration(isStoredInMemoryOnly: true)
            )
            items.forEach { container.mainContext.insert($0) }
            return container
        } catch {
            fatalError("Could not create the preview container: \(error)")
        }
    }()
}
#endif
