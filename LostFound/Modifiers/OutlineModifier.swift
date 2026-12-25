//
//  OutlineModifier.swift
//  LostFound
//

import SwiftUI

struct OutlineModifier: ViewModifier {
    let color: Color
    let cornerRadius: CGFloat

    func body(content: Content) -> some View {
        content
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(color, lineWidth: 1)
            )
    }
}

extension View {
    func outlined(
        _ color: Color = AppColors.border,
        cornerRadius: CGFloat = 12
    ) -> some View {
        modifier(OutlineModifier(color: color, cornerRadius: cornerRadius))
    }
}
