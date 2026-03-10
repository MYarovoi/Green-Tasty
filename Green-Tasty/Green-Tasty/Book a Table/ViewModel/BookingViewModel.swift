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
    private(set) var availableTables: [TableAvailability] = []
    
    var selectedLocationId: String = ""
    
    var selectedDate: Date = Date()
    var dateString: String {
            selectedDate.formatted(.iso8601.year().month().day())
        }
    var hasSelectedDate = false
    
    var selectedTime: Date = Date()
    var timeString: String {
            selectedTime.formatted(
                .dateTime
                    .hour(.twoDigits(amPM: .omitted))
                    .minute()
            )
        }
    var hasSelectedTime = false
    
    var guestCount: Int = 1
    var guestsString: String {
            String(guestCount)
        }
    
    init(restaurantManager: RestaurantManagerProtocol) {
        self.restaurantManager = restaurantManager
    }
    
    func fetchRestaurants() async {
        restaurants = await self.restaurantManager.getRestaurants()
    }
    
    func incrementGuestCount() {
        self.guestCount += 1
    }
    
    func decrementGuestCount() {
        guard self.guestCount > 1 else { return }
        self.guestCount -= 1
    }
    
    func fetchAvailableTables() async {
        availableTables = await restaurantManager.getTableAvailability(locationId: selectedLocationId, time: timeString, guests: guestsString)
    }
}
