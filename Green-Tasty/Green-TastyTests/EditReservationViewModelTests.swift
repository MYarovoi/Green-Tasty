//
//  EditReservationViewModelTests.swift
//  Green-TastyTests
//
//  Created by Sofiia Shalamai on 01.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct EditReservationViewModelTests {
    @Test("Edit reservation onAppear loads table capacity")
    @MainActor
    func editReservationOnAppearLoadsTableCapacity() async throws {
        let reservation = ReservationItem(
            reservationId: "reservation-1",
            locationId: "loc-1",
            tableNumber: 1,
            date: "2026-04-15",
            timeFrom: "12:00",
            timeTo: "13:00",
            guestsNumber: 1,
            status: ReservationStatus.reserved.rawValue,
            locationAddress: "Test address",
            feedbackSecretCode: nil,
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        )

        let viewModel = EditReservationViewModel(
            reservation: reservation,
            restaurantManager: MockRestaurantManager(),
            reservationsManager: MockReservationsManager(),
            coordinator: AppCoordinator(),
            maxGuests: 1
        )

        await viewModel.onAppear()

        #expect(viewModel.isLoadingCapacity == false)
        #expect(viewModel.maxGuests == 2)
    }

    @Test("Edit reservation guests string cannot be less than one")
    @MainActor
    func editReservationGuestsStringMinimumValue() async throws {
        let reservation = ReservationItem(
            reservationId: "reservation-1",
            locationId: "loc-1",
            tableNumber: 1,
            date: "2026-04-15",
            timeFrom: "18:00",
            timeTo: "19:00",
            guestsNumber: 2,
            status: ReservationStatus.reserved.rawValue,
            locationAddress: "Test address",
            feedbackSecretCode: nil,
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        )

        let viewModel = EditReservationViewModel(
            reservation: reservation,
            restaurantManager: MockRestaurantManager(),
            reservationsManager: MockReservationsManager(),
            coordinator: AppCoordinator(),
            maxGuests: 4
        )

        viewModel.guestsString = "0"
        #expect(viewModel.guestsString == "1")

        viewModel.guestsString = "-5"
        #expect(viewModel.guestsString == "1")

        viewModel.guestsString = "10"
        #expect(viewModel.guestsString == "4")
    }

    @Test("Edit reservation guests count increments and decrements")
    @MainActor
    func editReservationGuestsCountIncrementDecrement() async throws {
        let reservation = ReservationItem(
            reservationId: "reservation-1",
            locationId: "loc-1",
            tableNumber: 1,
            date: "2026-04-15",
            timeFrom: "18:00",
            timeTo: "19:00",
            guestsNumber: 2,
            status: ReservationStatus.reserved.rawValue,
            locationAddress: "Test address",
            feedbackSecretCode: nil,
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        )

        let viewModel = EditReservationViewModel(
            reservation: reservation,
            restaurantManager: MockRestaurantManager(),
            reservationsManager: MockReservationsManager(),
            coordinator: AppCoordinator(),
            maxGuests: 4
        )

        viewModel.incrementGuestCount()
        #expect(viewModel.guestsString == "3")

        viewModel.incrementGuestCount()
        #expect(viewModel.guestsString == "4")

        viewModel.incrementGuestCount()
        #expect(viewModel.guestsString == "4")

        viewModel.decrementGuestCount()
        #expect(viewModel.guestsString == "3")

        viewModel.decrementGuestCount()
        viewModel.decrementGuestCount()
        #expect(viewModel.guestsString == "1")

        viewModel.decrementGuestCount()
        #expect(viewModel.guestsString == "1")
    }

    @Test("Edit reservation updated reservation uses changed values")
    @MainActor
    func updatedReservationUsesChangedValues() async throws {
        let reservation = ReservationItem(
            reservationId: "reservation-1",
            locationId: "loc-1",
            tableNumber: 1,
            date: "2026-04-15",
            timeFrom: "18:00",
            timeTo: "19:00",
            guestsNumber: 2,
            status: ReservationStatus.reserved.rawValue,
            locationAddress: "Test address",
            feedbackSecretCode: nil,
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        )

        let viewModel = EditReservationViewModel(
            reservation: reservation,
            restaurantManager: MockRestaurantManager(),
            reservationsManager: MockReservationsManager(),
            coordinator: AppCoordinator(),
            maxGuests: 4
        )

        viewModel.timeFrom = "18:30"
        viewModel.timeTo = "19:30"
        viewModel.guestsString = "3"

        let updatedReservation = viewModel.updatedReservation

        #expect(updatedReservation.timeFrom == "18:30")
        #expect(updatedReservation.timeTo == "19:30")
        #expect(updatedReservation.guestsNumber == 3)
    }

    @Test("Save changes ignores invalid time range")
    @MainActor
    func saveChangesIgnoresInvalidTimeRange() async throws {
        let reservationsManager = MockReservationsManager()
        let reservations = try await reservationsManager.getReservations()
        let reservation = try #require(reservations.first)

        let coordinator = AppCoordinator()
        coordinator.presentSheet(.editReservation(reservation: reservation))

        let viewModel = EditReservationViewModel(
            reservation: reservation,
            restaurantManager: MockRestaurantManager(),
            reservationsManager: reservationsManager,
            coordinator: coordinator
        )

        viewModel.timeFrom = "20:00"
        viewModel.timeTo = "19:00"

        let reservationBeforeSave = reservation

        await viewModel.saveChanges()

        let reservationAfterSave = try #require(
            try await reservationsManager.getReservations()
                .first { $0.reservationId == reservation.reservationId }
        )

        #expect(reservationAfterSave == reservationBeforeSave)
        #expect(coordinator.sheet == .editReservation(reservation: reservation))
    }
    
    @Test("Save changes with valid values updates reservation and dismisses sheet")
    @MainActor
    func saveChangesWithValidValuesUpdatesReservationAndDismissesSheet() async throws {
        let reservationsManager = MockReservationsManager()
        let reservation = try #require(try await reservationsManager.getReservations().first)

        let coordinator = AppCoordinator()
        coordinator.presentSheet(.editReservation(reservation: reservation))

        let viewModel = EditReservationViewModel(
            reservation: reservation,
            restaurantManager: MockRestaurantManager(),
            reservationsManager: reservationsManager,
            coordinator: coordinator,
            maxGuests: 6
        )

        viewModel.timeFrom = "12:30"
        viewModel.timeTo = "14:00"
        viewModel.guestsString = "3"

        await viewModel.saveChanges()

        let updatedReservation = try #require(
            try await reservationsManager.getReservations()
                .first { $0.reservationId == reservation.reservationId }
        )

        #expect(updatedReservation.timeFrom == "12:30")
        #expect(updatedReservation.timeTo == "14:00")
        #expect(updatedReservation.guestsNumber == 3)
        #expect(coordinator.sheet == nil)
    }
}
