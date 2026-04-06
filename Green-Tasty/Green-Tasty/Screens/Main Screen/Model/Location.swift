//
//  Location.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import Foundation

struct LocationsWithInfo: Codable {
    let message: String
    let data: [Location]
    let error: String?
}

struct Location: Hashable, Identifiable, Codable {
    let id: String
    let name: String
    let address: String
    let description: String
    let photos: [String]
    let totalCapacity: Int
    let averageOccupancy: Double
    let imageUrl: String
    let rating: Double
    let timeFrom: String
    let timeTo: String
}
