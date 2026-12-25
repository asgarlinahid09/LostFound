//
//  HomeViewModel.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


import Foundation
import Observation
import SwiftData

@Observable
final class HomeViewModel {
    var searchText = ""
    var filter: ItemFilter = .all
    var errorMessage: String?

    func visibleItems(from items: [Item]) -> [Item] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        return items
            .filter { item in
                guard let type = filter.type else { return true }
                return item.type == type
            }
            .filter { item in
                query.isEmpty
                    || item.title.localizedStandardContains(query)
                    || item.location.localizedStandardContains(query)
                    || item.details.localizedStandardContains(query)
            }
            .sorted { first, second in
                if first.isResolved != second.isResolved {
                    return !first.isResolved
                }
                return first.date > second.date
            }
    }

    func toggleResolved(_ item: Item, in context: ModelContext) {
        do {
            try ItemStore(context: context).toggleResolved(item)
        } catch {
            errorMessage = "The item could not be updated. Please try again."
        }
    }

    func delete(_ item: Item, in context: ModelContext) {
        do {
            try ItemStore(context: context).delete(item)
        } catch {
            errorMessage = "The item could not be deleted. Please try again."
        }
    }
}
