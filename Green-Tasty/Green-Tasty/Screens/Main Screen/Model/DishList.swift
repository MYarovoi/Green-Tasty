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
    let errors: String?
}

struct Dish: Hashable, Codable {
    let id: String
    let dishId: String
    let locationId: String
    let name: String
    let price: Double
    let weight: String
    let imageUrl: String
    let category: String
    let popularityScore: Int
    let dietaryPreference: String
    let status: String
    
    var dishState: DishState {
        DishState(from: status)
    }
}
