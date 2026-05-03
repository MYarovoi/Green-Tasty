//
//  ReservationsViewModelTests.swift
//  Green-TastyTests
//
//  Created by Sofiia Shalamai on 01.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct ReservationsViewModelTests {
    @Test("Reservations onAppear loads reservations")
    @MainActor
    func reservationsOnAppearLoadsReservations() async throws {
        let viewModel = ReservationsViewModel(
            coordinator: AppCoordinator(),
            reservationsManager: MockReservationsManager(),
            feedbackManager: MockFeedbackManager()
        )

        await viewModel.onAppear()

        #expect(viewModel.reservations.isEmpty == false)
    }

    @Test("Fetch reservations loads reservations")
    @MainActor
    func fetchReservationsLoadsReservations() async throws {
        let viewModel = ReservationsViewModel(
            coordinator: AppCoordinator(),
            reservationsManager: MockReservationsManager(),
            feedbackManager: MockFeedbackManager()
        )

        await viewModel.fetchReservations()

        #expect(viewModel.reservations.isEmpty == false)
    }

    @Test("Delete tapped stores reservation to delete")
    @MainActor
    func deleteTappedStoresReservationToDelete() async throws {
        let viewModel = ReservationsViewModel(
            coordinator: AppCoordinator(),
            reservationsManager: MockReservationsManager(),
            feedbackManager: MockFeedbackManager()
        )

        await viewModel.fetchReservations()

        let reservation = try #require(viewModel.reservations.first)

        viewModel.deleteTapped(for: reservation)

        #expect(viewModel.reservationToDelete == reservation)
    }

    @Test("Dismiss delete alert clears reservation to delete")
    @MainActor
    func dismissDeleteAlertClearsReservationToDelete() async throws {
        let viewModel = ReservationsViewModel(
            coordinator: AppCoordinator(),
            reservationsManager: MockReservationsManager(),
            feedbackManager: MockFeedbackManager()
        )

        await viewModel.fetchReservations()

        let reservation = try #require(viewModel.reservations.first)
        viewModel.deleteTapped(for: reservation)

        viewModel.dismissDeleteAlert()

        #expect(viewModel.reservationToDelete == nil)
    }

    @Test("Confirm delete clears reservation to delete and updates reservation status")
    @MainActor
    func confirmDeleteClearsReservationToDeleteAndUpdatesReservationStatus() async throws {
        let viewModel = ReservationsViewModel(
            coordinator: AppCoordinator(),
            reservationsManager: MockReservationsManager(),
            feedbackManager: MockFeedbackManager()
        )

        await viewModel.fetchReservations()

        let reservation = try #require(viewModel.reservations.first)
        viewModel.deleteTapped(for: reservation)

        await viewModel.confirmDeleteTapped(for: reservation)

        let updatedReservation = try #require(
            viewModel.reservations.first { $0.reservationId == reservation.reservationId }
        )

        #expect(viewModel.reservationToDelete == nil)
        #expect(updatedReservation.status == ReservationStatus.canceled.rawValue)
    }
}
