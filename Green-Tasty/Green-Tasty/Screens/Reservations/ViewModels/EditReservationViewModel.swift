//
//  EditReservationViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.04.2026.
//

import Foundation

@Observable
final class EditReservationViewModel {
    let reservation: ReservationItem
    
    var timeFrom: String
    var timeTo: String
    
    var timeFromIsExtended: Bool = false
    var timeToIsExtended: Bool = false
    
    let availableTime: [String]
    let maxGuests: Int
    
    private var guestCountValue: Int
    private let onSave: (ReservationItem) -> Void
    private let onClose: () -> Void
    
    init(
        reservation: ReservationItem,
        onSave: @escaping (ReservationItem) -> Void,
        onClose: @escaping () -> Void,
        availableTime: [String] = ReservationEditMockData.availableTimes,
        maxGuests: Int = ReservationEditMockData.maxGuests
    ) {
        self.reservation = reservation
        self.timeFrom = reservation.timeFrom
        self.timeTo = reservation.timeTo
        self.guestCountValue = reservation.guestsNumber
        self.maxGuests = max(maxGuests, reservation.guestsNumber)
        self.onSave = onSave
        self.onClose = onClose
        self.availableTime = Array(
            Set(availableTime + [reservation.timeFrom, reservation.timeTo])
        ).sorted()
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
    
    func saveChanges() {
        guard timeFrom < timeTo else { return }
        onSave(updatedReservation)
    }

    func close() {
        onClose()
    }
}
