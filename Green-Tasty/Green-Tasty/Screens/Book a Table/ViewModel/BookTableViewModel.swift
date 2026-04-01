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
    private let sessionManager: SessionManagerProtocol
    let coordinator: AppCoordinator
    let authCoordinator: AuthCoordinator
    
    var parameters: ReservationParameters
    
    var alert: AppAlert?
    var showsLoginRequiredBanner: Bool = false
    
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
    
    init(
        bookingManager: BookingManagerProtocol,
        coordinator: AppCoordinator,
        authCoordinator: AuthCoordinator,
        sessionManager: SessionManagerProtocol,
        parameters: ReservationParameters
    ) {
        self.bookingManager = bookingManager
        self.coordinator = coordinator
        self.authCoordinator = authCoordinator
        self.sessionManager = sessionManager
        self.parameters = parameters
    }
    
    var isAuthorized: Bool {
        sessionManager.isAuthorized
    }
    
    func showLoginRequiredBanner() {
        showsLoginRequiredBanner = true
    }

    func dismissLoginRequiredBanner() {
        showsLoginRequiredBanner = false
    }

    func loginFromBannerTapped() {
        showsLoginRequiredBanner = false
        authCoordinator.present(.login())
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
