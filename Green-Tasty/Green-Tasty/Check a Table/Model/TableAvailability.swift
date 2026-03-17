//
//  TableAvailability.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

struct TableAvailability: Codable, Hashable, Identifiable {
    let id: String
    let locationAddress: String
    let tableNumber: String
    let capacity: String
    let availableSlots: [String]

    enum CodingKeys: String, CodingKey {
        case id = "locationId"
        case locationAddress
        case tableNumber
        case capacity
        case availableSlots
    }
}
