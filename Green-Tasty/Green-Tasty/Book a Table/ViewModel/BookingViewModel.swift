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
    
    var selectedDate: Date = Date()
    var hasSelectedDate = false
    
    var selectedTime: Date = Date()
    
    var guestCount: Int = 1
    
    init(restaurantManager: RestaurantManagerProtocol) {
        self.restaurantManager = restaurantManager
    }
    
    func fetchRestaurants() async {
        self.restaurants = await self.restaurantManager.getRestaurants()
    }
    
    func incrementGuestCount() {
        self.guestCount += 1
    }
    
    func decrementGuestCount() {
        guard self.guestCount > 1 else { return }
        self.guestCount -= 1
    }
}
