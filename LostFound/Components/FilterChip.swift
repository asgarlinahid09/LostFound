//
//  FilterChip.swift
//  LostFound
//
//  Created by Nahid Askerli on 25.12.26.

import SwiftUI

struct FilterChip: View {
    let filter: ItemFilter
    let isSelected: Bool
    let action: () -> Void

    private var color: Color {
        filter.type?.color ?? AppColors.brand
    }

    private var textColor: Color {
        if isSelected { return .white }
        return filter.type?.color ?? AppColors.brandText
    }

    private var backgroundColor: Color {
        if isSelected { return color }
        return filter.type?.backgroundColor ?? AppColors.fieldBackground
    }

    var body: some View {
        Button(action: action) {
            Text(filter.title)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(textColor)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Capsule().fill(backgroundColor))
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    HStack {
        FilterChip(filter: .all, isSelected: true) {}
        FilterChip(filter: .lost, isSelected: false) {}
        FilterChip(filter: .found, isSelected: false) {}
    }
}
