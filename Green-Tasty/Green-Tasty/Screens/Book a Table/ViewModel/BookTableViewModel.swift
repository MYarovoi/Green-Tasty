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

    var alert: AppAlert?

    private var currentReservationId: String?
    var timeFromIsExtended: Bool = false
    var timeToIsExtended: Bool = false
    var isTimeValid: Bool = false

    var table: TableAvailability { parameters.table }
    var date: String { parameters.date }
    var guestCount: Int {
        get { parameters.guestsNumber }
        set { parameters = ReservationParameters(table: table, date: date, guestsNumber: newValue, timeFrom: timeFrom, timeTo: timeTo) }
    }
    var timeFrom: String {
        get { parameters.timeFrom }
        set { parameters = ReservationParameters(table: table, date: date, guestsNumber: guestCount, timeFrom: newValue, timeTo: timeTo) }
    }
    
    var timeTo: String {
        get { parameters.timeTo }
        set { parameters = ReservationParameters(table: table, date: date, guestsNumber: guestCount, timeFrom: timeFrom, timeTo: newValue) }
    }

    var availableEndTimeSlots: [String] {
        guard let startDate = timeFrom.toDate() else {
            return table.availableSlots
        }
        
        let maxEndDate = startDate.addingTimeInterval(4 * 60 * 60)
        
        return table.availableSlots.filter { slot in
            guard let slotDate = slot.toDate() else { return false }
            return slotDate > startDate && slotDate <= maxEndDate
        }
    }

    init(
        bookingManager: BookingManagerProtocol,
        coordinator: AppCoordinator,
        parameters: ReservationParameters
    ) {
        self.bookingManager = bookingManager
        self.coordinator = coordinator
        self.parameters = parameters
    }

    func makeReservation() async throws -> BookingResponse {
        do {
            let response = try await bookingManager.bookTable(with: parameters)
            print("DEBUG: booking created with id:", response.reservationId)

            currentReservationId = response.reservationId

            coordinator.presentSheet(.reservationSuccess(bookingResponse: response,
                                                         viewModel: self))

            return response
        } catch {
            print("DEBUG: Error booking table: \(error)")
            throw error
        }
    }
    
    func validateAndSetTimeFrom(_ time: String) {
        guard let newStartTime = time.toDate(),
              let currentEndTime = timeTo.toDate() else {
            timeFrom = time
            return
        }
        
        if newStartTime >= currentEndTime {
            isTimeValid = true
        } else {
            timeFrom = time
        }
    }
    
    func validateAndSetTimeTo(_ time: String) {
        guard let currentStartTime = timeFrom.toDate(),
              let newEndTime = time.toDate() else {
            timeTo = time
            return
        }
        
        if newEndTime <= currentStartTime {
            isTimeValid = true
        } else {
            timeTo = time
        }
    }
    
    func editTapped(for reservation: ReservationItem) {
        coordinator.presentSheet(.editReservation(reservation: reservation))
    }

    func cancelReservation() async throws {
        guard let reservationId = currentReservationId else {
                    alert = AppAlert(
                        title: "Error",
                        message: "No reservation to cancel", onConfirm: { [weak coordinator] in
                            coordinator?.dismissSheet()
                            coordinator?.popToRoot()
                        })
                    return
                }

                do {
                    try await bookingManager.cancelReservation(reservationId: reservationId)
                    currentReservationId = nil

                    alert = AppAlert(
                        title: "Reservation Canceled",
                        message: "Your reservation has been canceled successfully.", onConfirm: { [weak coordinator] in
                            coordinator?.dismissSheet()
                            coordinator?.popToRoot()
                        })

                    print("DEBUG: reservation cancelled: \(reservationId)")
                } catch {
                    alert = AppAlert(
                        title: "Cancellation Failed",
                        message: error.localizedDescription, onConfirm: { [weak coordinator] in
                            coordinator?.dismissSheet()
                            coordinator?.popToRoot()
                        })

                    print("DEBUG: Failed to cancel reservation: \(error)")
                }
    }
}

// MARK: - GuestsPickerProtocol extension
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
