//
//  ErrorAlert.swift
//  LostFound
//
//  Created by Nahid Askerli on 25.12.26.

import SwiftUI

extension View {
    func errorAlert(message: Binding<String?>) -> some View {
        alert(
            "Something went wrong",
            isPresented: Binding(
                get: { message.wrappedValue != nil },
                set: { isShown in
                    if !isShown { message.wrappedValue = nil }
                }
            )
        ) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(message.wrappedValue ?? "")
        }
    }
}
