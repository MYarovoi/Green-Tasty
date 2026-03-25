//
//  Location.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import Foundation

struct Location: Hashable, Identifiable {
    let id: String
    let name: String
    let address: String
    let description: String
    let photos: [String]
    let totalCapacity: String
    let averageOccupancy: String
    let imageUrl: String
    let rating: String
}
