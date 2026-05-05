//
//  DishInfoResponse.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 04.05.2026.
//

import Foundation

struct DishInfoResponse: Codable {
    let message: String
    let data: DishInfo
    let error: String?
}

struct DishInfo: Codable {
    let dishId: String
    let locationId: String
    let name: String
    let description: String
    let ingredients: String
    let caloriesKcal: String
    let proteins: String
    let fats: String
    let carbohydrates: String
    let vitaminsAndMinerals: String
    let price: Double
    let weight: String
    let status: String
    let category: String
    let dietaryPreference: String
    let imageUrl: String
}
