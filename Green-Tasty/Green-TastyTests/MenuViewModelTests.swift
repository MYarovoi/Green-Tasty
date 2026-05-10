//
//  MenuViewModelTests.swift
//  Green-TastyTests
//
//  Created by Mykyta Yarovoi on 04.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct MenuViewModelTests {

    @Test("Dishes are sorted by price in ascending order")
    @MainActor
    func sortByPrice() async throws {
        let coordinator = AppCoordinator()
        let manager = MockRestaurantManager()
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
        let manager = MockRestaurantManager()
        let viewModel = MenuViewModel(coordinator: coordinator, restaurantManager: manager)
        
        await viewModel.fetchDishes()
        viewModel.selectedCourse = .appetizers
        viewModel.sortCriteria = nil
        
        let filtered = viewModel.sortedDishes
        #expect(filtered.count == 2)
        #expect(filtered.allSatisfy { $0.category?.uppercased() == "APPETIZERS" })
    }
}
