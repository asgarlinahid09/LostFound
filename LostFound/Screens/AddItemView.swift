//
//  AddItemView.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


import PhotosUI
import SwiftData
import SwiftUI
import UIKit

struct AddItemView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = AddItemViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Type")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    TypePicker(selection: $viewModel.type)
                }

                FormField(
                    label: "Item name",
                    placeholder: "AirPods",
                    text: $viewModel.title,
                    error: viewModel.titleError
                )

                FormField(
                    label: "Location (optional)",
                    placeholder: "Baku, 28 May",
                    text: $viewModel.location
                )

                FormField(
                    label: "Description",
                    placeholder: "Color, size, special marks...",
                    text: $viewModel.details,
                    error: viewModel.detailsError,
                    isMultiline: true
                )

                photoSection
                saveButton
            }
            .padding(16)
        }
        .scrollDismissesKeyboard(.interactively)
        .navigationTitle("Add item")
        .task(id: viewModel.pickerItem) {
            await viewModel.loadPhoto()
        }
        .errorAlert(message: $viewModel.errorMessage)
    }

    @ViewBuilder
    private var photoSection: some View {
        if let data = viewModel.photoData, let image = UIImage(data: data) {
            VStack(spacing: 10) {
                Color.clear
                    .frame(height: 180)
                    .overlay {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .accessibilityLabel("Selected photo")

                Button("Remove photo", role: .destructive) {
                    viewModel.removePhoto()
                }
                .font(.subheadline)
            }
        } else {
            PhotosPicker(selection: $viewModel.pickerItem, matching: .images) {
                Group {
                    if viewModel.isLoadingPhoto {
                        ProgressView()
                    } else {
                        Label("Add photo (optional)", systemImage: "camera")
                    }
                }
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(
                            Color.secondary.opacity(0.4),
                            style: StrokeStyle(lineWidth: 1, dash: [5])
                        )
                )
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        }
    }

    private var saveButton: some View {
        Button {
            if viewModel.save(in: context) {
                dismiss()
            }
        } label: {
            Text("Save item")
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(AppColors.brand)
                )
        }
        .buttonStyle(.plain)
        .disabled(viewModel.isLoadingPhoto)
        .opacity(viewModel.isLoadingPhoto ? 0.5 : 1)
    }
}

#Preview {
    NavigationStack {
        AddItemView()
    }
    .modelContainer(for: Item.self, inMemory: true)
}
