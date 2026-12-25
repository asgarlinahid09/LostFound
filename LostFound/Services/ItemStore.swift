//
//  ItemStore.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


import Foundation
import SwiftData

struct ItemStore {
    let context: ModelContext

    func add(_ item: Item) throws {
        context.insert(item)
        do {
            try context.save()
        } catch {
            context.delete(item)
            throw error
        }
    }

    func toggleResolved(_ item: Item) throws {
        item.isResolved.toggle()
        do {
            try context.save()
        } catch {
            item.isResolved.toggle()
            throw error
        }
    }

    func delete(_ item: Item) throws {
        context.delete(item)
        do {
            try context.save()
        } catch {
            context.rollback()
            throw error
        }
    }
}
