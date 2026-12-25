//
//  HomeView.swift
//  LostFound
//
//  Created by Nahid Askerli on 23.12.26.
//

import SwiftData
import SwiftUI

struct HomeView: View {
    @Environment(\.modelContext) private var context
    @Query private var items: [Item]
    @State private var viewModel = HomeViewModel()
    @State private var isAddingItem = false

    var body: some View {
        let visibleItems = viewModel.visibleItems(from: items)

        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 12) {
                    SearchBar(text: $viewModel.searchText)
                    filters

                    if visibleItems.isEmpty {
                        emptyState
                    } else {
                        ForEach(visibleItems) { item in
                            row(for: item)
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 96)
                .animation(.default, value: visibleItems.map(\.persistentModelID))
            }
            .scrollDismissesKeyboard(.immediately)
            .navigationTitle("Lost & Found")
            .overlay(alignment: .bottomTrailing) { addButton }
            .navigationDestination(for: Item.self) { item in
                DetailView(item: item) {
                    viewModel.delete(item, in: context)
                }
            }
            .navigationDestination(isPresented: $isAddingItem) {
                AddItemView()
            }
            .errorAlert(message: $viewModel.errorMessage)
        }
    }

    private var filters: some View {
        HStack(spacing: 8) {
            ForEach(ItemFilter.allCases) { filter in
                FilterChip(filter: filter, isSelected: viewModel.filter == filter) {
                    viewModel.filter = filter
                }
            }
        }
    }

    private func row(for item: Item) -> some View {
        NavigationLink(value: item) {
            ItemRow(item: item)
        }
        .buttonStyle(.plain)
        .contextMenu {
            Button {
                viewModel.toggleResolved(item, in: context)
            } label: {
                Label(
                    item.isResolved ? "Mark as active" : "Mark as resolved",
                    systemImage: item.isResolved ? "arrow.uturn.backward" : "checkmark"
                )
            }
        }
    }

    @ViewBuilder
    private var emptyState: some View {
        if items.isEmpty {
            ContentUnavailableView(
                "No items yet",
                systemImage: "shippingbox",
                description: Text("Tap + to post something you lost or found.")
            )
            .padding(.top, 60)
        } else {
            ContentUnavailableView(
                "Nothing found",
                systemImage: "magnifyingglass",
                description: Text("Try another word or filter.")
            )
            .padding(.top, 60)
        }
    }

    private var addButton: some View {
        Button {
            isAddingItem = true
        } label: {
            Image(systemName: "plus")
                .font(.title2.weight(.semibold))
                .foregroundStyle(.white)
                .frame(width: 58, height: 58)
                .background(Circle().fill(AppColors.brand))
                .shadow(color: .black.opacity(0.2), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
        .padding(20)
        .accessibilityLabel("Add item")
    }
}

#if DEBUG
#Preview("With items") {
    HomeView()
        .modelContainer(PreviewData.container)
}
#endif

#Preview("Empty") {
    HomeView()
        .modelContainer(for: Item.self, inMemory: true)
}
