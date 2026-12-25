//
//  LostFoundApp.swift
//  LostFound
//
//  Created by Nahid Askerli on 23.12.26.
//

import SwiftData
import SwiftUI

@main
struct LostFoundApp: App {
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(for: Item.self)
    }
}
