//
//  HomeView.swift
//  LostFound
//
//  Created by Nahid Askerli on 23.12.26.
//

import SwiftUI

struct HomeView: View {
    @State var searchProduct: String = ""
    var body: some View {
        NavigationStack {
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.gray)

                TextField("Search", text: $searchProduct)
                    .textFieldStyle(.plain)
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(.gray.opacity(0.15))
            )
            .padding(.horizontal)
            
            ScrollView(.vertical) {
                ScrollView(.horizontal) {
                    HStack(spacing: 10,){
                        Button {
                            
                        } label: {
                            Text("All")
                                .foregroundStyle(.white)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 8)
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(.teal)
                                )
                        }
                        .buttonStyle(.plain)
                        
                        Button {
                            
                        } label: {
                            Text("Lost")
                                .foregroundStyle(.red)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 8)
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(.red).opacity(0.2)
                                )
                        }
                        Button {
                            
                        } label: {
                            Text("Found")
                                .foregroundStyle(.green)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 8)
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(.teal).opacity(0.2)
                                )
                        }

                    }
                }
            }
            .navigationTitle("Lost&Found")
        }
    }
}

#Preview {
    HomeView()
}
