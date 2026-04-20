//
//  Green_TastyTests.swift
//  Green-TastyTests
//
//  Created by Mykyta Yarovoi on 10.04.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct Green_TastyTests {

//SUT: CheckTablesViewModel
    @Test("Valid time testing")
    func formatValidMorningTime() async throws {
        let coordinator = await AppCoordinator()
        let restaurantManager = await MOCK_RestaurantManager()
        let viewModel = await CheckTablesViewModel(
            restaurantManager: restaurantManager,
            coordinator: coordinator
        )
        
        let result = await viewModel.formatSlot("09:30")
        #expect(result == "9:30 AM")
    }
    
    @Test("Book table with parameters")
    @MainActor
    func makeReservationParameters() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MOCK_RestaurantManager()
        let viewModel = CheckTablesViewModel(
            restaurantManager: restaurantManager,
            coordinator: coordinator
        )
        
        let testTable = TableAvailability(
            locationId: "loc-1",
            locationAddress: "123 Test Street",
            tableNumber: 5,
            capacity: 4,
            availableSlots: ["18:00", "18:30", "19:00"]
        )
        
        let testTime = "18:30"
        
        viewModel.confirmSelection()
        let result = viewModel.makeReservationParameters(for: testTable, timeFrom: testTime)
        
        #expect(result.table == testTable, "Table number should be same within parameters")
        #expect(result.guestsNumber == 1, "Guest number should be set to 1 by defolt")
        #expect(result.timeFrom == testTime, "Time start should be same within parameters")
        #expect(result.date.isEmpty == false, "Date shoudn't be empty")
    }
    
    @Test("Slot pairs filtering and time calculation")
    @MainActor
    func slotPairsGeneration() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MOCK_RestaurantManager()
        let viewModel = CheckTablesViewModel(
            restaurantManager: restaurantManager,
            coordinator: coordinator
        )
        
        viewModel.selectedRestaurant = Location(id: "loc-1",
                                              name: "Starbucks",
                                              address: "1 Deribasivska St, Odesa",
                                              description: "",
                                              photos: [""],
                                              totalCapacity: 30,
                                              averageOccupancy: 0.65,
                                              imageUrl: "",
                                              rating: 4.5,
                                              timeFrom: "10:00",
                                              timeTo: "23:00")
        
        let calendar = Calendar.current
        let testTime = calendar.date(bySettingHour: 12, minute: 0, second: 0, of: Date())!
        await MainActor.run {
            viewModel.selectedTime = testTime
        }
        
        await viewModel.fetchAvailableTables()
        let slots = viewModel.slotPairs
        
        #expect(slots.count > 0, "Should have available time slots")
        
        let allSlotsValid = slots.allSatisfy { slot in
            slot.startTime >= "12:00"
        }
        #expect(allSlotsValid, "All slots should start at or after selected time")
        
        let sortedStartTimes = slots.map { $0.startTime }
        #expect(sortedStartTimes == sortedStartTimes.sorted(), "Slots should be sorted")
    }
    
    @Test("Empty slot pairs when no tables available")
    func emptySlotPairs() async throws {
        let coordinator = await AppCoordinator()
        let restaurantManager = await MOCK_RestaurantManager()
        let viewModel = await CheckTablesViewModel(
            restaurantManager: restaurantManager,
            coordinator: coordinator
        )
        
        let slots = await viewModel.slotPairs
        
        #expect(slots.isEmpty, "Should return empty array when no tables available")
    }
    
    @Test("Guests count cannot be less than 1")
    @MainActor
    func guestsStringMinimumValue() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MOCK_RestaurantManager()
        let viewModel = CheckTablesViewModel(
            restaurantManager: restaurantManager,
            coordinator: coordinator
        )
        
        #expect(viewModel.guestCount == 1, "Initial guest count should be 1")
        #expect(viewModel.guestsString == "1", "Initial guests string should be '1'")
        
        viewModel.guestsString = "0"
        #expect(viewModel.guestCount == 1, "Guest count should remain 1 when set to 0")
        #expect(viewModel.guestsString == "1", "Guests string should remain '1' when set to '0'")
        
        viewModel.guestsString = "-5"
        #expect(viewModel.guestCount == 1, "Guest count should remain 1 when set to negative")
        #expect(viewModel.guestsString == "1", "Guests string should remain '1' when set to negative")
        
        viewModel.decrementGuestCount()
        #expect(viewModel.guestCount == 1, "Guest count should not go below 1 when decrementing")
        
        viewModel.guestsString = "5"
        #expect(viewModel.guestCount == 5, "Guest count should be set to 5")
        #expect(viewModel.guestsString == "5", "Guests string should be '5'")
    }
    
    @Test("Guests count increment and decrement")
    @MainActor
    func guestsCountIncrementDecrement() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MOCK_RestaurantManager()
        let viewModel = CheckTablesViewModel(
            restaurantManager: restaurantManager,
            coordinator: coordinator
        )
        
        #expect(viewModel.guestCount == 1)
        
        viewModel.incrementGuestCount()
        #expect(viewModel.guestCount == 2, "Guest count should increment to 2")
        
        viewModel.incrementGuestCount()
        viewModel.incrementGuestCount()
        #expect(viewModel.guestCount == 4, "Guest count should increment to 4")
        
        viewModel.decrementGuestCount()
        #expect(viewModel.guestCount == 3, "Guest count should decrement to 3")
        
        viewModel.decrementGuestCount()
        viewModel.decrementGuestCount()
        #expect(viewModel.guestCount == 1, "Guest count should decrement to 1")

        viewModel.decrementGuestCount()
        #expect(viewModel.guestCount == 1, "Guest count should not go below 1")
    }
    
    //SUT: BookTableViewModel
    @Test("Make reservation successfully")
    @MainActor
    func makeReservationSuccess() async throws {
        let coordinator = AppCoordinator()
        let bookingManager = MOCK_BookingManager()
        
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
            timeFrom: "18:30"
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

    @Test("Make reservation with different guest counts")
    @MainActor
    func makeReservationDifferentGuestCounts() async throws {
        let coordinator = AppCoordinator()
        let bookingManager = MOCK_BookingManager()
        
        let testTable = TableAvailability(
            locationId: "loc-3",
            locationAddress: "789 Test Boulevard",
            tableNumber: 10,
            capacity: 8,
            availableSlots: ["17:00", "17:30", "18:00"]
        )
        
        for guestCount in 1...8 {
            let parameters = ReservationParameters(
                table: testTable,
                date: "2026-04-18",
                guestsNumber: guestCount,
                timeFrom: "17:30"
            )
            
            let viewModel = BookTableViewModel(
                bookingManager: bookingManager,
                coordinator: coordinator,
                parameters: parameters
            )
            
            let response = try await viewModel.makeReservation()
            
            #expect(response.guestsNumber == guestCount, "Guest count should be \(guestCount)")
        }
    }
    
    @Test("Cancel reservation without existing reservation ID")
    @MainActor
    func cancelReservationWithoutId() async throws {
        let coordinator = AppCoordinator()
        let bookingManager = MOCK_BookingManager()
        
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
            timeFrom: "18:30"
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
        let bookingManager = MOCK_BookingManager()
        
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
            timeFrom: "18:30"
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
    
    //SUT:MenuViewModel
    @Test("Dishes are sorted by price in ascending order")
    @MainActor
    func sortByPrice() async throws {
        let coordinator = AppCoordinator()
        let manager = MOCK_RestaurantManager()
        let viewModel = MenuViewModel(coordinator: coordinator, restaurantManager: manager)
        
        await viewModel.fetchDishes()
        viewModel.sortCriteria = .price
        viewModel.selectedCourse = nil
        
        let sorted = viewModel.sortedDishes
        #expect(sorted[0].price == 7.49)
        #expect(sorted[1].price == 8.99)
        #expect(sorted[2].price == 9.99)
    }
    
    @Test("Dishes are filtered by selected course")
    @MainActor
    func filterByCourse() async throws {
        let coordinator = AppCoordinator()
        let manager = MOCK_RestaurantManager()
        let viewModel = MenuViewModel(coordinator: coordinator, restaurantManager: manager)
        
        await viewModel.fetchDishes()
        viewModel.selectedCourse = .appetizers
        viewModel.sortCriteria = nil
        
        let filtered = viewModel.sortedDishes
        #expect(filtered.count == 2)
        #expect(filtered.allSatisfy { $0.category?.uppercased().contains("APPETIZERS") == true })
    }
    
    //SUT: LocationScreenViewModel
    @Test("Feedbacks filtered by selected tab")
    @MainActor
    func testFeedbacksFilteredByTab() async {
        let mockManager = MOCK_RestaurantManager()
        let mockCoordinator = AppCoordinator()
        let viewModel = LocationScreenViewModel(
            restaurantId: "loc-1",
            coordinator: mockCoordinator,
            restaurantManager: mockManager
        )
        
        await viewModel.fetchData()
        
        viewModel.selectedTab = .cuisine
        #expect(viewModel.feedbacks.count == 2)
        
        viewModel.selectedTab = .service
        #expect(viewModel.feedbacks.count == 1)
    }
    
    @Test("Feedbacks sorted by top rated first")
    @MainActor
    func testSortByTopRatedFirst() async {
        let mockManager = MOCK_RestaurantManager()
        let mockCoordinator = AppCoordinator()
        let viewModel = LocationScreenViewModel(
            restaurantId: "loc-1",
            coordinator: mockCoordinator,
            restaurantManager: mockManager
        )
        
        await viewModel.fetchData()
        
        viewModel.sortCriteria = .topRatedFirst
        let sorted = viewModel.feedbacks
        
        #expect(sorted.count >= 2, "Should have at least 2 feedbacks")
        
        if sorted.count >= 2 {
            #expect(sorted[0].rate >= sorted[1].rate, "First feedback should have higher or equal rating than second")
        }

        if sorted.count >= 3 {
            #expect(sorted[1].rate >= sorted[2].rate, "Second feedback should have higher or equal rating than third")
        }
    }
    
    @Test("Feedbacks sorted by newest first")
    @MainActor
    func testSortByNewestFirst() async {
        let mockManager = MOCK_RestaurantManager()
        let mockCoordinator = AppCoordinator()
        let viewModel = LocationScreenViewModel(
            restaurantId: "loc-1",
            coordinator: mockCoordinator,
            restaurantManager: mockManager
        )
        
        await viewModel.fetchData()
        
        viewModel.sortCriteria = .newestFirst
        let sorted = viewModel.feedbacks
        
        #expect(sorted.count >= 2, "Should have at least 2 feedbacks")
        
        if sorted.count >= 2 {
            #expect(sorted[0].date >= sorted[1].date, "First feedback should be newer than or equal to second")
        }
        
        if sorted.count >= 3 {
            #expect(sorted[1].date >= sorted[2].date, "Second feedback should be newer than or equal to third")
        }
    }
}
