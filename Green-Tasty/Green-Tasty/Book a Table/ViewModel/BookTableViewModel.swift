//
//  BookTableViewModel.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import Foundation

@Observable
final class BookTableViewModel {
    private var bookingManager: BookingManagerProtocol
    
    let restaurantId: String
    let tableNumber: String
    let date: String
    var guestCount: Int
    var timeFrom: Date
    
    var timeTo: Date {
        timeFrom.addingTimeInterval(90 * 60)
    }
    
    var timeFromIsExtended: Bool = false
    var timeToIsExtended: Bool = false
    
    init(bookingManager: BookingManagerProtocol, restaurantId: String, tableNumber: String, date: String, guestCount: Int, timeFrom: Date) {
        self.bookingManager = bookingManager
        self.restaurantId = restaurantId
        self.tableNumber = tableNumber
        self.date = date
        self.guestCount = guestCount
        self.timeFrom = timeFrom
    }
    
    func makeReservation() async {
        let gests = String(guestCount)
        
        do {
            try await bookingManager.bookTable(locationId: restaurantId, tableNumber: tableNumber, date: date, guestNumber: gests, timeFrom: "")
        } catch {
            print("DEBUG: Error booking table: \(error)")
        }
    }
}

extension BookTableViewModel: GuestsPickerProtocol {
    var guestsString: String {
        get { String(guestCount) }
        set {
            if let value = Int(newValue) {
                guestCount = max(1, value)
            }
        }
    }
    
    func incrementGuestCount() {
        self.guestCount += 1
    }
    
    func decrementGuestCount() {
        guard self.guestCount > 1 else { return }
        self.guestCount -= 1
    }
}
