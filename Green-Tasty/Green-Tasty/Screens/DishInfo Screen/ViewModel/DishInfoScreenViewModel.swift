//
//  DishInfoScreenViewModel.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 04.05.2026.
//

import Foundation

@MainActor
@Observable
final class DishInfoScreenViewModel {
    private let restaurantManager: RestaurantManagerProtocol
    let coordinator: AppCoordinator
    
    private(set) var isLoading: Bool = true
    var dish: DishInfo? = nil
    
    init(restaurantManager: RestaurantManagerProtocol, coordinator: AppCoordinator) {
        self.restaurantManager = restaurantManager
        self.coordinator = coordinator
    }
    
    func getDish(locationId: String, dishId: String) async {
        do {
            dish = try await restaurantManager.getDishInfo(locationId: locationId, dishId: dishId)
            isLoading = false
        } catch {
            print("DEBUG: Error getting dish info")
        }
    }
}
