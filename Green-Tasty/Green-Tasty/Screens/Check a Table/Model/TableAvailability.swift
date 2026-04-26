//
//  TableAvailability.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

struct TablesResponse: Decodable, Hashable {
    let message: String
    let data: [TableAvailability]
    let errors: [String: String]?
}

struct TableAvailability: Codable, Hashable {
    let locationId: String
    let locationAddress: String
    let tableNumber: Int
    let capacity: Int
    let availableSlots: [String]
}
