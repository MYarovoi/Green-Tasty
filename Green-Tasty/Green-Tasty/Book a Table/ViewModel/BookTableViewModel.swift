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
    
    let table: TableAvailability
    let date: String
    var guestCount: Int
    var timeFrom: String
    
    private var currentReservationId: String?
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.timeZone = TimeZone.current
        
        guard let date = formatter.date(from: date) else {
            return date
        }
        
        let displayFormatter = DateFormatter()
        displayFormatter.dateStyle = .long
        displayFormatter.timeZone = TimeZone.current
        displayFormatter.locale = Locale(identifier: "en_US")
        
        return displayFormatter.string(from: date)
    }
    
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
    
    
    init(bookingManager: BookingManagerProtocol, coordinator: AppCoordinator, table: TableAvailability, date: String, guestCount: Int, timeFrom: String) {
        self.bookingManager = bookingManager
        self.coordinator = coordinator
        self.table = table
        self.date = date
        self.guestCount = guestCount
        self.timeFrom = timeFrom
    }
    
    func makeReservation() async throws -> BookingResponse {
        do {
            let parameters = ReservationParameters(table: table, date: date, guestsNumber: guestCount, timeFrom: timeFrom)
            let response = try await bookingManager.bookTable(with: parameters)
            
            currentReservationId = response.reservationId
            
            coordinator.presentSheet(.reservationSuccess(bookingResponse: response,
                                                         viewModel: self))
            
            return response
        } catch {
            print("DEBUG: Error booking table: \(error)")
            throw error
        }
    }
    
    func cancelReservation() async throws {
        guard let reservationId = currentReservationId else {
            print("DEBUG: No reservation ID available")
            throw BookingError.serverMessage("No reservation to cancel")
        }
        
        do {
            try await bookingManager.cancelReservation(reservationId: reservationId)
            currentReservationId = nil
        } catch {
            print("DEBUG: Failed to cancel reservation: \(error)")
            throw error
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

extension BookTableViewModel: Hashable {
    static func == (lhs: BookTableViewModel, rhs: BookTableViewModel) -> Bool {
        lhs === rhs
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(ObjectIdentifier(self))
    }
}
