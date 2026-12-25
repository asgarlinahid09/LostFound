//
//  FormField.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


import SwiftUI

struct FormField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var error: String?
    var isMultiline = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            TextField(placeholder, text: $text, axis: isMultiline ? .vertical : .horizontal)
                .lineLimit(isMultiline ? 3...6 : 1...1)
                .textFieldStyle(.plain)
                .padding(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(error == nil ? AppColors.border : AppColors.lost, lineWidth: 1)
                )
                .accessibilityLabel(label)

            if let error {
                Text(error)
                    .font(.caption)
                    .foregroundStyle(AppColors.lost)
            }
        }
    }
}

#Preview {
    @Previewable @State var text = ""
    FormField(
        label: "Item name",
        placeholder: "AirPods",
        text: $text,
        error: "Enter the item name"
    )
    .padding()
}
