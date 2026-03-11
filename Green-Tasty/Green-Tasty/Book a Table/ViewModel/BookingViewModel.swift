//
//  BookingViewModel.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

@MainActor
@Observable
final class BookingViewModel {
    private var restaurantManager: RestaurantManagerProtocol
    private(set) var restaurants: [Restaurant] = []
    private(set) var availableTables: [TableAvailability] = []
    
    var slotPairs: [(String, String)] {
        let slots = availableTables.flatMap { $0.availableSlots }
        return Array(zip(slots, slots.dropFirst()))
    }
    
    var selectedRestaurant: Restaurant? = Restaurant(id: "2", address: "48 Rustaveli Avenue", description: "", totalCapacity: "3", averageOccupancy: "12", imageUrl: "", rating: "2")
    
    var selectedDate: Date = Date()
    var dateString: String {
            selectedDate.formatted(.iso8601.year().month().day())
        }
    var hasSelectedDate = false
    private let slotInputFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter
    }()

    private let slotOutputFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()
    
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
        guard let locationId = selectedRestaurant?.id else { return }
        
        availableTables = await restaurantManager.getTableAvailability(locationId: locationId, time: timeString, guests: guestsString)
    }
    
    func formatSlot(_ slot: String) -> String {
        guard let date = slotInputFormatter.date(from: slot) else { return slot }
        return slotOutputFormatter.string(from: date)
    }
}
