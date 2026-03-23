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
    
    var parameters: ReservationParameters
    
    private var currentReservationId: String?
    var timeFromIsExtended: Bool = false
    
    var table: TableAvailability { parameters.table }
    var date: String { parameters.date }
    var guestCount: Int {
        get { parameters.guestsNumber }
        set { parameters = ReservationParameters(table: table, date: date, guestsNumber: newValue, timeFrom: timeFrom) }
    }
    var timeFrom: String {
        get { parameters.timeFrom }
        set { parameters = ReservationParameters(table: table, date: date, guestsNumber: guestCount, timeFrom: newValue) }
    }
    
    var formattedDate: String { parameters.formattedDate }
    var formattedTimeFrom: String { parameters.formattedTimeFrom }
    var timeTo: String { parameters.timeTo }
    
    init(bookingManager: BookingManagerProtocol, coordinator: AppCoordinator, parameters: ReservationParameters) {
        self.bookingManager = bookingManager
        self.coordinator = coordinator
        self.parameters = parameters
    }
    
    func makeReservation() async throws -> BookingResponse {
        do {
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
            
            print("DEBUG: reservation cancelled: \(reservationId)")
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
