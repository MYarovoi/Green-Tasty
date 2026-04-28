//
//  DishList.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import Foundation

struct DishList: Hashable, Codable {
    let message: String
    let data: [Dish]
    let errors: [String: String]?
}

struct Dish: Hashable, Codable {
    let locationId: String?
    let id: String?
    let name: String
    let description: String?
    let price: Double
    let category: String?
    let dietaryPreference: String?
    let weight: String?
    let imageUrl: String
}
