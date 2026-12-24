//
//  ItemRow.swift
//  LostFound
//
//  Created by Nahid Askerli on 24.12.26.
//

import SwiftUI

struct ItemRow: View {
    let image: UIImage
    let productName: String
    let address: String
    let date: Date
    var body: some View {
        HStack(spacing: .infinity) {
            HStack(spacing: 30) {
//                Image(uiImage: image)
                Circle()
                    .fill(.red)
                    .frame(width: 16, height: 15)
                    .background {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.gray).opacity(0.4)
                            .frame(width: 50, height: 50)
                    }
                VStack(alignment: .leading) {
                    Text(productName)
                        .font(.system(size: 24))
                        .fontWeight(.bold)
                    Text(address)
                        .font(.system(size: 24))
                    Text(date, style: .date)
                        .font(.system(size: 24))
                    
                }
                Text("Lost")
                    .foregroundStyle(.red.opacity(0.8))
                    .font(.system(size: 24))
                    .fontWeight(.semibold)
            }
        }
        .padding(30)
        .background(
            RoundedRectangle(cornerRadius: 20).fill(.gray).opacity(0.2)
        )
        
    }
}

#Preview {
    ItemRow(
        image: .actions,
        productName: "Airpods",
        address: "Baku",
        date: .now
    )
    ItemRow(
        image: .actions,
        productName: "Black Wallet",
        address: "Naxchivan",
        date: .distantPast
    )
}
