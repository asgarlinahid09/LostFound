//
//  ButtonStyles.swift
//  LostFound
//

import SwiftUI

struct FilledButtonStyle: ButtonStyle {
    var color: Color = AppColors.brand

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(color)
            )
            .opacity(configuration.isPressed ? 0.7 : 1)
    }
}

struct OutlinedButtonStyle: ButtonStyle {
    let color: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(color)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .outlined(color.opacity(0.4), cornerRadius: 14)
            .contentShape(Rectangle())
            .opacity(configuration.isPressed ? 0.7 : 1)
    }
}
