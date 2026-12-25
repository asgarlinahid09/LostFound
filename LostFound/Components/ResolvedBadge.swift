//
//  ResolvedBadge.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.


import SwiftUI

struct ResolvedBadge: View {
    var body: some View {
        Text("RESOLVED")
            .font(.caption2.weight(.semibold))
            .foregroundStyle(.secondary)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(Capsule().fill(AppColors.fieldBackground))
    }
}

#Preview {
    ResolvedBadge()
}
