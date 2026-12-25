//
//  AppColors.swift
//  LostFound
//
//  Created by Nahid Askerli on 23.12.26.


import SwiftUI

enum AppColors {
    static let brand = Color("Brand")
    static let brandText = Color("BrandText")
    static let lost = Color("Lost")
    static let lostBackground = Color("LostBackground")
    static let found = Color("Found")
    static let foundBackground = Color("FoundBackground")
    static let fieldBackground = Color("FieldBackground")
    static let border = Color("Border")
}

extension ItemType {
    var color: Color {
        switch self {
        case .lost: AppColors.lost
        case .found: AppColors.found
        }
    }

    var backgroundColor: Color {
        switch self {
        case .lost: AppColors.lostBackground
        case .found: AppColors.foundBackground
        }
    }
}
