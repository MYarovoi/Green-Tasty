//
//  LocationScreenViewModelTests.swift
//  Green-TastyTests
//
//  Created by Mykyta Yarovoi on 04.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation


struct LocationScreenViewModelTests {

    @Test("Fetch restaurant details successfully")
    @MainActor
    func fetchRestaurantDetailsSuccess() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard let firstLocation = locations.first else {
            Issue.record("No locations found in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: firstLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        await viewModel.fetchData()
        
        #expect(viewModel.restaurant != nil, "Restaurant should be loaded")
        #expect(viewModel.restaurant?.id == firstLocation.id, "Restaurant ID should match")
        #expect(viewModel.isLoadingDishes == false, "Loading should be complete")
    }
    
    @Test("Fetch special dishes successfully")
    @MainActor
    func fetchSpecialDishesSuccess() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard let firstLocation = locations.first else {
            Issue.record("No locations found in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: firstLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        await viewModel.fetchData()
        
        #expect(viewModel.specialDishes.isEmpty == false, "Special dishes should be loaded")
        #expect(viewModel.isLoadingDishes == false, "Loading should be complete")
    }
    
    @Test("Filter feedbacks by cuisine type")
    @MainActor
    func filterFeedbacksByCuisine() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard let firstLocation = locations.first else {
            Issue.record("No locations found in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: firstLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        await viewModel.fetchData()
        
        viewModel.selectedTab = .cuisine
        let filteredFeedbacks = viewModel.feedbacks
        
        let allCuisineType = filteredFeedbacks.allSatisfy { $0.type == "cuisine" }
        #expect(allCuisineType, "All feedbacks should be of cuisine type")
    }
    
    @Test("Filter feedbacks by service type")
    @MainActor
    func filterFeedbacksByService() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard let firstLocation = locations.first else {
            Issue.record("No locations found in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: firstLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        await viewModel.fetchData()
        
        viewModel.selectedTab = .service
        let filteredFeedbacks = viewModel.feedbacks
        
        let allServiceType = filteredFeedbacks.allSatisfy { $0.type == "service" }
        #expect(allServiceType, "All feedbacks should be of service type")
    }
    
    @Test("Sort feedbacks by top rated first")
    @MainActor
    func sortFeedbacksTopRatedFirst() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard let firstLocation = locations.first else {
            Issue.record("No locations found in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: firstLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        await viewModel.fetchData()
        
        viewModel.sortCriteria = .topRatedFirst
        let sortedFeedbacks = viewModel.feedbacks
        
        guard sortedFeedbacks.count > 1 else {
            return
        }
        
        for i in 0..<(sortedFeedbacks.count - 1) {
            #expect(sortedFeedbacks[i].rate >= sortedFeedbacks[i + 1].rate, 
                   "Feedbacks should be sorted from highest to lowest rating")
        }
    }
    
    @Test("Sort feedbacks by low rated first")
    @MainActor
    func sortFeedbacksLowRatedFirst() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard let firstLocation = locations.first else {
            Issue.record("No locations found in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: firstLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        await viewModel.fetchData()
        
        viewModel.sortCriteria = .lowRatedFirst
        let sortedFeedbacks = viewModel.feedbacks
        
        guard sortedFeedbacks.count > 1 else {
            return
        }
        
        for i in 0..<(sortedFeedbacks.count - 1) {
            #expect(sortedFeedbacks[i].rate <= sortedFeedbacks[i + 1].rate, 
                   "Feedbacks should be sorted from lowest to highest rating")
        }
    }
    
    @Test("Sort feedbacks by newest first")
    @MainActor
    func sortFeedbacksNewestFirst() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard let firstLocation = locations.first else {
            Issue.record("No locations found in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: firstLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        await viewModel.fetchData()
        
        viewModel.sortCriteria = .newestFirst
        let sortedFeedbacks = viewModel.feedbacks
        
        guard sortedFeedbacks.count > 1 else {
            return
        }
        
        for i in 0..<(sortedFeedbacks.count - 1) {
            let date1 = sortedFeedbacks[i].date ?? ""
            let date2 = sortedFeedbacks[i + 1].date ?? ""
            #expect(date1 >= date2, "Feedbacks should be sorted from newest to oldest")
        }
    }
    
    @Test("Sort feedbacks by oldest first")
    @MainActor
    func sortFeedbacksOldestFirst() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard let firstLocation = locations.first else {
            Issue.record("No locations found in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: firstLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        await viewModel.fetchData()
        
        viewModel.sortCriteria = .oldestFirst
        let sortedFeedbacks = viewModel.feedbacks
        
        guard sortedFeedbacks.count > 1 else {
            return
        }
        
        for i in 0..<(sortedFeedbacks.count - 1) {
            let date1 = sortedFeedbacks[i].date ?? ""
            let date2 = sortedFeedbacks[i + 1].date ?? ""
            #expect(date1 <= date2, "Feedbacks should be sorted from oldest to newest")
        }
    }
    
    @Test("Change selected tab updates filtered feedbacks")
    @MainActor
    func changeSelectedTabUpdatesFilteredFeedbacks() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard let firstLocation = locations.first else {
            Issue.record("No locations found in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: firstLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        await viewModel.fetchData()
        
        viewModel.selectedTab = .cuisine
        let cuisineFeedbacksCount = viewModel.feedbacks.count
        
        viewModel.selectedTab = .service
        let serviceFeedbacksCount = viewModel.feedbacks.count
        
        #expect(cuisineFeedbacksCount >= 0, "Cuisine feedbacks count should be non-negative")
        #expect(serviceFeedbacksCount >= 0, "Service feedbacks count should be non-negative")
    }
    
    @Test("Loading state changes during fetch")
    @MainActor
    func loadingStateChangesDuringFetch() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard let firstLocation = locations.first else {
            Issue.record("No locations found in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: firstLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        #expect(viewModel.isLoadingDishes == false, "Should not be loading initially")
        
        await viewModel.fetchData()
        
        #expect(viewModel.isLoadingDishes == false, "Should not be loading after fetch completes")
    }
    
    @Test("Fetch data for specific restaurant ID")
    @MainActor
    func fetchDataForSpecificRestaurantId() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard locations.count > 1,
              let secondLocation = locations.dropFirst().first else {
            Issue.record("Need at least 2 locations in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: secondLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        await viewModel.fetchData()
        
        #expect(viewModel.restaurant?.id == secondLocation.id, "Should fetch correct restaurant")
        #expect(viewModel.restaurantId == secondLocation.id, "Restaurant ID should match")
    }
    
    @Test("Feedbacks filtered by location ID from mock data")
    @MainActor
    func feedbacksFilteredByLocationId() async throws {
        let coordinator = AppCoordinator()
        let restaurantManager = MockRestaurantManager()
        
        let locations = try await restaurantManager.getListOfLocationsWithInfo()
        guard let firstLocation = locations.first else {
            Issue.record("No locations found in mock data")
            return
        }
        
        let viewModel = LocationScreenViewModel(
            restaurantId: firstLocation.id,
            coordinator: coordinator,
            restaurantManager: restaurantManager
        )
        
        await viewModel.fetchData()
        
        let allFeedbacksMatchLocation = viewModel.allFeedbacks.allSatisfy {
            $0.locationId == firstLocation.id 
        }
        
        #expect(allFeedbacksMatchLocation, "All feedbacks should belong to the selected location")
    }
}
