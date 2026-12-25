//
//  ItemRow.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.
//

import SwiftData
import SwiftUI

struct ItemRow: View {
    let item: Item

    private var subtitle: String {
        let time = item.date.formatted(.relative(presentation: .named))
        return item.location.isEmpty ? time : "\(item.location) · \(time)"
    }

    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 10)
                .fill(item.type.backgroundColor)
                .frame(width: 44, height: 44)
                .overlay {
                    Circle()
                        .fill(item.type.color)
                        .frame(width: 18, height: 18)
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .lineLimit(2)

                if item.isResolved {
                    ResolvedBadge()
                }

                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            .multilineTextAlignment(.leading)

            Spacer(minLength: 8)

            Text(item.type.title.uppercased())
                .font(.caption.weight(.bold))
                .foregroundStyle(item.type.color)
        }
        .padding(14)
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(AppColors.border, lineWidth: 1)
        )
        .contentShape(Rectangle())
        .opacity(item.isResolved ? 0.55 : 1)
        .accessibilityElement(children: .combine)
    }
}

#if DEBUG
#Preview {
    VStack(spacing: 12) {
        ForEach(PreviewData.items) { item in
            ItemRow(item: item)
        }
    }
    .padding()
    .modelContainer(PreviewData.container)
}
#endif
