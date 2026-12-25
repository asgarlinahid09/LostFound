//
//  TypePicker.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


import SwiftUI

struct TypePicker: View {
    @Binding var selection: ItemType

    var body: some View {
        HStack(spacing: 10) {
            ForEach(ItemType.allCases, id: \.self) { type in
                button(for: type)
            }
        }
    }

    private func button(for type: ItemType) -> some View {
        let isSelected = selection == type

        return Button {
            selection = type
        } label: {
            Text(type.title)
                .font(.body.weight(isSelected ? .semibold : .regular))
                .foregroundStyle(isSelected ? type.color : Color.primary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(isSelected ? type.backgroundColor : Color.clear)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(isSelected ? type.color : AppColors.border, lineWidth: 1)
                )
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    @Previewable @State var type = ItemType.lost
    TypePicker(selection: $type)
        .padding()
}
