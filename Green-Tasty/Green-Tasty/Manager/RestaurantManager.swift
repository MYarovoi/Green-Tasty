//
//  RestaurantManager.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

protocol RestaurantManagerProtocol {
    func getRestaurants() async -> [Restaurant]
}

class MOCK_RestaurantManager: RestaurantManagerProtocol {
    func getRestaurants() -> [Restaurant] {
        guard let url = Bundle.main.url(forResource: "restaurants_mock", withExtension: "json") else {
            fatalError("JSON file not found")
        }
        
        do {
            let data = try Data(contentsOf: url)
            let restaurants = try JSONDecoder().decode([Restaurant].self, from: data)
            return restaurants
        } catch {
            print("DEBUG: Decoding error:", error)
            return []
        }
    }
}

