//
//  Restaurant.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

struct Restaurant: Codable, Identifiable, Hashable {
    let id: String
    let address: String
    let description: String
    let totalCapacity: String
    let averageOccupancy: String
    let imageUrl: String
    let rating: String
}
