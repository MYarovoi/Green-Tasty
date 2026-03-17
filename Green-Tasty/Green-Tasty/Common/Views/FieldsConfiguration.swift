//
//  FieldsConfiguration.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import SwiftUI

enum FieldsConfiguration {
    typealias UI = LayoutConstants
    
    case checkTable
    case bookTable
    
    var color: Color {
        switch self {
        case .checkTable: return Color("NeutralNeutral 900")
        case .bookTable: return Color("Green200")
        }
    }
    
    var fontWeight: Font.Weight {
        switch self {
        case .checkTable:
            return .light
        case .bookTable:
            return .medium
        }
    }
}
