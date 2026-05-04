//
//  CheckTablesViewModelTests.swift
//  Green-TastyTests
//
//  Created by Mykyta Yarovoi on 04.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct CheckTablesViewModelTests {

    @Test("Valid time testing")
    func formatValidMorningTime() async throws {
        let coordinator = await AppCoordinator()
        let restaurantManager = await MockRestaurantManager()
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
        let restaurantManager = MockRestaurantManager()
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
        let testTimeTo = "20:00"
        
        viewModel.confirmSelection()
        let result = viewModel.makeReservationParameters(for: testTable, timeFrom: testTime, timeTo: testTimeTo)
        
        #expect(result.table == testTable, "Table number should be same within parameters")
        #expect(result.guestsNumber == 1, "Guest number should be set to 1 by default")
        #expect(result.timeFrom == testTime, "Time start should be same within parameters")
        #expect(result.timeTo == testTimeTo, "Time end should be same within parameters")
        #expect(result.date.isEmpty == false, "Date shouldn't be empty")
    }
    
    @Test("Time slots filtering and time calculation")
    @MainActor
    func timeSlotsGeneration() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        let viewModel = CheckTablesViewModel(
            restaurantManager: restaurantManager,
            coordinator: coordinator
        )
        
        let testTable = TableAvailability(
            locationId: "loc-1",
            locationAddress: "123 Test Street",
            tableNumber: 5,
            capacity: 4,
            availableSlots: ["10:00", "12:00", "14:00", "16:00", "18:00"]
        )
        
        let calendar = Calendar.current
        let testTime = calendar.date(bySettingHour: 12, minute: 0, second: 0, of: Date())!
        viewModel.selectedTime = testTime
        
        let slots = viewModel.getTimeSlots(for: testTable)
        
        #expect(slots.count > 0, "Should have available time slots")
        
        let allSlotsValid = slots.allSatisfy { slot in
            slot.startTime >= "12:00"
        }
        #expect(allSlotsValid, "All slots should start at or after selected time")
        
        let sortedStartTimes = slots.map { $0.startTime }
        #expect(sortedStartTimes == sortedStartTimes.sorted(), "Slots should be sorted")
    }
    
    @Test("Empty time slots when table has no available slots")
    @MainActor
    func emptyTimeSlots() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        let viewModel = CheckTablesViewModel(
            restaurantManager: restaurantManager,
            coordinator: coordinator
        )
        
        let emptyTable = TableAvailability(
            locationId: "loc-1",
            locationAddress: "123 Test Street",
            tableNumber: 1,
            capacity: 2,
            availableSlots: []
        )
        
        let slots = viewModel.getTimeSlots(for: emptyTable)
        
        #expect(slots.isEmpty, "Should return empty array when no slots available")
    }
    
    @Test("Guests count cannot be less than 1")
    @MainActor
    func guestsStringMinimumValue() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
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
        let restaurantManager = MockRestaurantManager()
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

}
