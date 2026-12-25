//
//  DetailViewModel.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


import Foundation
import Observation
import SwiftData

@Observable
final class DetailViewModel {
    let item: Item
    var isConfirmingDelete = false
    var errorMessage: String?

    init(item: Item) {
        self.item = item
    }

    var resolveButtonTitle: String {
        item.isResolved ? "Mark as active" : "Mark as resolved"
    }

    func toggleResolved(in context: ModelContext) {
        do {
            try ItemStore(context: context).toggleResolved(item)
        } catch {
            errorMessage = "The item could not be updated. Please try again."
        }
    }
}
