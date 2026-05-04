//
//  BookTableViewModelTests.swift
//  Green-TastyTests
//
//  Created by Mykyta Yarovoi on 04.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct BookTableViewModelTests {

    @Test("Make reservation successfully")
    @MainActor
    func makeReservationSuccess() async throws {
        let coordinator = AppCoordinator()
        let bookingManager = MockBookingManager()
        
        let testTable = TableAvailability(
            locationId: "loc-1",
            locationAddress: "123 Test Street",
            tableNumber: 2,
            capacity: 4,
            availableSlots: ["18:00", "18:30", "19:00"]
        )
        
        let parameters = ReservationParameters(
            table: testTable,
            date: "2026-04-15",
            guestsNumber: 2,
            timeFrom: "12:30",
            timeTo: "14:00"
        )
        
        let viewModel = BookTableViewModel(
            bookingManager: bookingManager,
            coordinator: coordinator,
            parameters: parameters
        )
        
        let response = try await viewModel.makeReservation()
        
        #expect(response.reservationId.isEmpty == false, "Reservation ID should not be empty")
        #expect(response.tableNumber == testTable.tableNumber, "Table number should match")
    }

    @Test("Make reservation with small party")
    @MainActor
    func makeReservationSmallParty() async throws {
        let coordinator = AppCoordinator()
        let bookingManager = MockBookingManager()
        
        let testTable = TableAvailability(
            locationId: "loc-3",
            locationAddress: "789 Test Boulevard",
            tableNumber: 2,
            capacity: 8,
            availableSlots: ["17:00", "17:30", "18:00"]
        )
        
        let parameters = ReservationParameters(
            table: testTable,
            date: "2026-04-18",
            guestsNumber: 2,
            timeFrom: "17:30",
            timeTo: "19:30"
        )
        
        let viewModel = BookTableViewModel(
            bookingManager: bookingManager,
            coordinator: coordinator,
            parameters: parameters
        )
        
        let response = try await viewModel.makeReservation()
        
        #expect(response.reservationId.isEmpty == false, "Reservation ID should not be empty")
        #expect(response.tableNumber == testTable.tableNumber, "Table number should match")
    }
    
    @Test("Make reservation with large party")
    @MainActor
    func makeReservationLargeParty() async throws {
        let coordinator = AppCoordinator()
        let bookingManager = MockBookingManager()
        
        let testTable = TableAvailability(
            locationId: "loc-3",
            locationAddress: "789 Test Boulevard",
            tableNumber: 2,
            capacity: 8,
            availableSlots: ["17:00", "17:30", "18:00"]
        )
        
        let parameters = ReservationParameters(
            table: testTable,
            date: "2026-04-18",
            guestsNumber: 8,
            timeFrom: "17:30",
            timeTo: "19:30"
        )
        
        let viewModel = BookTableViewModel(
            bookingManager: bookingManager,
            coordinator: coordinator,
            parameters: parameters
        )
        
        let response = try await viewModel.makeReservation()
        
        #expect(response.reservationId.isEmpty == false, "Reservation ID should not be empty")
        #expect(response.tableNumber == testTable.tableNumber, "Table number should match")
    }
    
    @Test("Cancel reservation without existing reservation ID")
    @MainActor
    func cancelReservationWithoutId() async throws {
        let coordinator = AppCoordinator()
        let bookingManager = MockBookingManager()
        
        let testTable = TableAvailability(
            locationId: "loc-1",
            locationAddress: "123 Test Street",
            tableNumber: 5,
            capacity: 4,
            availableSlots: ["18:00", "18:30", "19:00"]
        )
        
        let parameters = ReservationParameters(
            table: testTable,
            date: "2026-04-15",
            guestsNumber: 4,
            timeFrom: "18:30",
            timeTo: "20:30"
        )
        
        let viewModel = BookTableViewModel(
            bookingManager: bookingManager,
            coordinator: coordinator,
            parameters: parameters
        )

        try await viewModel.cancelReservation()
        
        let alert = viewModel.alert
        #expect(alert != nil, "Alert should be set")
        #expect(alert?.title == "Error", "Alert title should be 'Error'")
        #expect(alert?.message == "No reservation to cancel", "Alert message should indicate no reservation")
    }

    @Test("Cancel reservation successfully")
    @MainActor
    func cancelReservationSuccess() async throws {
        let coordinator = AppCoordinator()
        let bookingManager = MockBookingManager()
        
        let testTable = TableAvailability(
            locationId: "loc-1",
            locationAddress: "123 Test Street",
            tableNumber: 5,
            capacity: 4,
            availableSlots: ["18:00", "18:30", "19:00"]
        )
        
        let parameters = ReservationParameters(
            table: testTable,
            date: "2026-04-15",
            guestsNumber: 4,
            timeFrom: "18:30",
            timeTo: "20:30"
        )
        
        let viewModel = BookTableViewModel(
            bookingManager: bookingManager,
            coordinator: coordinator,
            parameters: parameters
        )
        
        _ = try await viewModel.makeReservation()
        
        try await viewModel.cancelReservation()
        
        let alert = viewModel.alert
        #expect(alert != nil, "Alert should be set after cancellation")
        #expect(alert?.title == "Reservation Canceled", "Alert title should be 'Reservation Canceled'")
        #expect(alert?.message == "Your reservation has been canceled successfully.", "Alert should show success message")
    }

}
