//
//  EditReservationViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.04.2026.
//

import Foundation

@MainActor
@Observable
final class EditReservationViewModel {
    let reservation: ReservationItem

    var timeFrom: String
    var timeTo: String

    var timeFromIsExtended: Bool = false
    var timeToIsExtended: Bool = false

    let availableTime: [String]
    var maxGuests: Int
    var isLoadingCapacity: Bool = false

    private let restaurantManager: RestaurantManagerProtocol
    private let reservationsManager: ReservationsManagerProtocol
    private let coordinator: AppCoordinator
    private var guestCountValue: Int
    var isTimeValid: Bool = false

    init(
        reservation: ReservationItem,
        restaurantManager: RestaurantManagerProtocol,
        reservationsManager: ReservationsManagerProtocol,
        coordinator: AppCoordinator,
        availableTime: [String]? = nil,
        maxGuests: Int? = nil
    ) {
        let resolvedAvailableTime = availableTime ?? ReservationEditMockData.availableTimes
        let resolvedMaxGuests = maxGuests ?? ReservationEditMockData.maxGuests

        self.reservation = reservation
        self.restaurantManager = restaurantManager
        self.reservationsManager = reservationsManager
        self.coordinator = coordinator
        self.timeFrom = reservation.timeFrom
        self.timeTo = reservation.timeTo
        self.guestCountValue = reservation.guestsNumber
        self.maxGuests = max(resolvedMaxGuests, reservation.guestsNumber)
        self.availableTime = Array(
            Set(resolvedAvailableTime + [reservation.timeFrom, reservation.timeTo])
        ).sorted()
    }

    func onAppear() async {
        isLoadingCapacity = true
        defer { isLoadingCapacity = false }

        do {
            let response = try await restaurantManager.getTableAvailability(
                locationId: reservation.locationId,
                date: reservation.date,
                time: reservation.timeFrom,
                guests: String(reservation.guestsNumber)
            )

            if let matchedTable = response.data.first(where: { $0.tableNumber == reservation.tableNumber }) {
                maxGuests = max(matchedTable.capacity, reservation.guestsNumber)
            }
        } catch {
            print("DEBUG: Failed to load table capacity: \(error)")
        }
    }

    var updatedReservation: ReservationItem {
        ReservationItem(
            reservationId: reservation.reservationId,
            locationId: reservation.locationId,
            tableNumber: reservation.tableNumber,
            date: reservation.date,
            timeFrom: timeFrom,
            timeTo: timeTo,
            guestsNumber: guestCountValue,
            status: reservation.status,
            locationAddress: reservation.locationAddress,
            feedbackSecretCode: reservation.feedbackSecretCode,
            serviceFeedbackId: reservation.serviceFeedbackId,
            cuisineFeedbackId: reservation.cuisineFeedbackId
        )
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
}

extension EditReservationViewModel: GuestsPickerProtocol {
    var guestsString: String {
        get { String(guestCountValue) }
        set {
            if let value = Int(newValue) {
                guestCountValue = min(maxGuests, max(1, value))
            }
        }
    }

    func incrementGuestCount() {
        if guestCountValue < maxGuests {
            guestCountValue += 1
        }
    }

    func decrementGuestCount() {
        guard guestCountValue > 1 else { return }
        guestCountValue -= 1
    }

    func saveChanges() async {
        guard timeFrom < timeTo else { return }

        do {
            _ = try await reservationsManager.editReservation(updatedReservation)
            coordinator.dismissSheet()
        } catch {
            print("DEBUG: Failed to update reservation: \(error)")
        }
    }

    func close() {
        coordinator.dismissSheet()
    }
}
