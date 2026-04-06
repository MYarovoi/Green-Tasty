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
    let error: String?
}

struct Dish: Hashable, Codable {
    let name: String
    let price: Double
    let weight: String
    let imageUrl: String
}
