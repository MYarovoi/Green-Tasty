//
//  BookTableViewModel.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import Foundation

@Observable
final class BookTableViewModel {
    private let bookingManager: BookingManagerProtocol
    let coordinator: AppCoordinator
    
    var reservation: BookingResponse? = nil
    
    let restaurantId: String
    let tableNumber: String
    let date: String
    var guestCount: Int
    var timeFrom: String
    
    var formattedTimeFrom: String {
        guard let date = timeFrom.toDate() else { return "" }
        return date.toString
    }
    
    var timeTo: String {
        guard let date = timeFrom.toDate() else {
            return ""
        }
        
        let endDate = date.addingTimeInterval(90 * 60)
        return endDate.toString
    }
    
    var timeFromIsExtended: Bool = false
    var timeToIsExtended: Bool = false
    
    
    init(bookingManager: BookingManagerProtocol, coordinator: AppCoordinator, restaurantId: String, tableNumber: String, date: String, guestCount: Int, timeFrom: String) {
        self.bookingManager = bookingManager
        self.coordinator = coordinator
        self.restaurantId = restaurantId
        self.tableNumber = tableNumber
        self.date = date
        self.guestCount = guestCount
        self.timeFrom = timeFrom
    }
    
    func makeReservation() async {
        let gests = String(guestCount)
        
        do {
            reservation = try await bookingManager.bookTable(locationId: restaurantId, tableNumber: tableNumber, date: date, guestNumber: gests, timeFrom: timeFrom)
        } catch {
            print("DEBUG: Error booking table: \(error)")
        }
    }
}

//MARK: - GuestsPickerProtocol extension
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
