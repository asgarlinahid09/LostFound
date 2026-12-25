//
//  DetailView.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


import SwiftData
import SwiftUI
import UIKit

struct DetailView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: DetailViewModel
    @State private var shouldDelete = false

    private let onDelete: () -> Void

    init(item: Item, onDelete: @escaping () -> Void) {
        _viewModel = State(initialValue: DetailViewModel(item: item))
        self.onDelete = onDelete
    }

    private var item: Item { viewModel.item }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                photo
                info.padding(16)
                actions.padding(.horizontal, 16)
            }
            .padding(.bottom, 24)
        }
        .navigationBarTitleDisplayMode(.inline)
        .confirmationDialog(
            "Delete this item?",
            isPresented: $viewModel.isConfirmingDelete,
            titleVisibility: .visible
        ) {
            Button("Delete", role: .destructive) {
                shouldDelete = true
                dismiss()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This cannot be undone.")
        }
        // Delete only after the screen has closed, so it never reads a deleted item.
        .onDisappear {
            if shouldDelete { onDelete() }
        }
        .errorAlert(message: $viewModel.errorMessage)
    }

    private var photo: some View {
        AppColors.fieldBackground
            .frame(height: 240)
            .overlay {
                if let data = item.photoData, let image = UIImage(data: data) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .accessibilityLabel("Photo of \(item.title)")
                } else {
                    Image(systemName: "photo")
                        .font(.system(size: 52))
                        .foregroundStyle(.secondary)
                        .accessibilityHidden(true)
                }
            }
            .clipped()
    }

    private var info: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Text(item.type.title.uppercased())
                    .font(.caption.weight(.bold))
                    .foregroundStyle(item.type.color)

                if item.isResolved {
                    ResolvedBadge()
                }
            }

            Text(item.title)
                .font(.title2.bold())
                .foregroundStyle(AppColors.brandText)

            VStack(alignment: .leading, spacing: 4) {
                if !item.location.isEmpty {
                    Label(item.location, systemImage: "mappin.and.ellipse")
                }
                Label(
                    item.date.formatted(.relative(presentation: .named)),
                    systemImage: "clock"
                )
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)

            Text(item.details)
                .font(.body)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var actions: some View {
        VStack(spacing: 10) {
            Button {
                withAnimation {
                    viewModel.toggleResolved(in: context)
                }
            } label: {
                Label(
                    viewModel.resolveButtonTitle,
                    systemImage: item.isResolved ? "arrow.uturn.backward" : "checkmark"
                )
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(item.isResolved ? AppColors.brand : AppColors.found)
                )
            }

            Button {
                viewModel.isConfirmingDelete = true
            } label: {
                Text("Delete")
                    .font(.headline)
                    .foregroundStyle(AppColors.lost)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(AppColors.lost.opacity(0.4), lineWidth: 1)
                    )
                    .contentShape(Rectangle())
            }
        }
        .buttonStyle(.plain)
    }
}

#if DEBUG
#Preview {
    NavigationStack {
        DetailView(item: PreviewData.items[0]) {}
    }
    .modelContainer(PreviewData.container)
}
#endif
