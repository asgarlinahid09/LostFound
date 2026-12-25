//
//  AddItemViewModel.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


import Foundation
import Observation
import PhotosUI
import SwiftData
import SwiftUI

@Observable
final class AddItemViewModel {
    var type: ItemType = .lost
    var title = ""
    var location = ""
    var details = ""

    var pickerItem: PhotosPickerItem?
    private(set) var photoData: Data?
    private(set) var isLoadingPhoto = false

    var errorMessage: String?
    private var didTrySaving = false

    var titleError: String? {
        didTrySaving && trimmed(title).isEmpty ? "Enter the item name" : nil
    }

    var detailsError: String? {
        didTrySaving && trimmed(details).isEmpty ? "Add a short description" : nil
    }

    private var isValid: Bool {
        !trimmed(title).isEmpty && !trimmed(details).isEmpty
    }

    func loadPhoto() async {
        guard let pickerItem else { return }
        isLoadingPhoto = true
        defer { isLoadingPhoto = false }

        do {
            let data = try await pickerItem.loadTransferable(type: Data.self)
            guard !Task.isCancelled else { return }

            if let data, let compressed = PhotoCompressor.compress(data) {
                photoData = compressed
            } else {
                photoFailed()
            }
        } catch {
            guard !Task.isCancelled else { return }
            photoFailed()
        }
    }

    private func photoFailed() {
        pickerItem = nil
        errorMessage = "This photo could not be opened. Please choose another one."
    }

    func removePhoto() {
        pickerItem = nil
        photoData = nil
    }

    func save(in context: ModelContext) -> Bool {
        didTrySaving = true
        guard isValid else { return false }

        let item = Item(
            title: trimmed(title),
            details: trimmed(details),
            location: trimmed(location),
            type: type,
            photoData: photoData
        )

        do {
            try ItemStore(context: context).add(item)
            return true
        } catch {
            errorMessage = "The item could not be saved. Please try again."
            return false
        }
    }

    private func trimmed(_ text: String) -> String {
        text.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
