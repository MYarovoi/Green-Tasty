//
//  RestaurantManager.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

protocol RestaurantManagerProtocol {
    func getRestaurants() async -> [Restaurant]
    func getTableAvailability(locationId: String, date: String, time: String, guests: String) async -> [TableAvailability]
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
    
    func getTableAvailability(locationId: String, date: String, time: String, guests: String) -> [TableAvailability] {
        guard let url = Bundle.main.url(forResource: "tables_mock", withExtension: "json") else {
            fatalError("JSON file not found")
        }
        
        do {
            let data = try Data(contentsOf: url)
            let availableTables = try JSONDecoder().decode([TableAvailability].self, from: data)
            return availableTables.filter {
                guard let capacity = Int($0.capacity),
                      let guestsCount = Int(guests) else { return false }

                return $0.locationId == locationId &&
                       capacity >= guestsCount &&
                       $0.availableSlots.contains(time)
            }
        } catch {
            print("DEBUG: Decoding error:", error)
            return []
        }
    }
}

