//
//  BookingViewModel.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

@MainActor
@Observable
class BookingViewModel {
    private var restaurantManager: RestaurantManagerProtocol
    private(set) var restaurants: [Restaurant] = []
    
    init(restaurantManager: RestaurantManagerProtocol) {
        self.restaurantManager = restaurantManager
    }
    
    func fetchRestaurants() async {
        self.restaurants = await self.restaurantManager.getRestaurants()
    }
}
