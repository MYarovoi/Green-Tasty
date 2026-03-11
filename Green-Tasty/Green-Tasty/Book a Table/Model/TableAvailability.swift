//
//  TableAvailability.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

struct TableAvailability: Codable, Hashable {
    let locationId: String
    let locationAddress: String
    let tableNumber: String
    let capacity: String
    let availableSlots: [String]
}
