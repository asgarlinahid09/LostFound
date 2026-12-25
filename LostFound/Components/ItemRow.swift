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
                    .secondaryText()
                    .lineLimit(2)
            }
            .multilineTextAlignment(.leading)

            Spacer(minLength: 8)

            Text(item.type.title)
                .typeTag(item.type)
        }
        .padding(14)
        .outlined(cornerRadius: 14)
        .contentShape(Rectangle())
        .opacity(item.isResolved ? 0.55 : 1)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    VStack(spacing: 12) {
        ForEach(PreviewData.items) { item in
            ItemRow(item: item)
        }
    }
    .padding()
    .modelContainer(PreviewData.container)
}
