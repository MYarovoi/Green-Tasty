//
//  Locations.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 19.03.2026.
//

import Foundation

struct Locations: Hashable, Codable {
    let message: String
    let data: [RestaurantLocation]
    let errors: String?
}

struct RestaurantLocation: Hashable, Codable {
    let locationId: String
    let address: String
}
