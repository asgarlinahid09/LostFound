//
//  TextModifiers.swift
//  LostFound
//

import SwiftUI

struct SecondaryTextModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .foregroundStyle(.secondary)
    }
}

struct TypeTagModifier: ViewModifier {
    let type: ItemType

    func body(content: Content) -> some View {
        content
            .font(.caption.weight(.bold))
            .foregroundStyle(type.color)
            .textCase(.uppercase)
    }
}

extension View {
    func secondaryText() -> some View {
        modifier(SecondaryTextModifier())
    }

    func typeTag(_ type: ItemType) -> some View {
        modifier(TypeTagModifier(type: type))
    }
}
