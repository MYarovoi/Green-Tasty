//
//  MainScreenViewModel.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import Foundation

@MainActor
@Observable
final class MainScreenViewModel {
    private let coordinator: AppCoordinator
    private let restaurantManager: RestaurantManagerProtocol
    
    private(set) var dishes: [Dish] = []
    private(set) var locations: [Location] = []
    
    var isLoadingDishes = false
    var isLoadingLocations = false
    
    init(coordinator: AppCoordinator, restaurantManager: RestaurantManagerProtocol) {
        self.coordinator = coordinator
        self.restaurantManager = restaurantManager
    }
    
    func fetchData() async {
        isLoadingDishes = true
        isLoadingLocations = true
        
        async let dishesTask = restaurantManager.getListOfPopularDishes()
        async let locationsTask = restaurantManager.getListOfLocationsWithInfo()

        do {
            let (dishes, locations) = try await (dishesTask, locationsTask)
            self.dishes = dishes
            self.locations = locations
            isLoadingDishes = false
            isLoadingLocations = false
        } catch {
            self.dishes = []
            self.locations = []
            isLoadingDishes = false
            isLoadingLocations = false
        }
    }
    
    func presentMenu() {
        coordinator.push(.menu)
    }
    
    func presentRestaurantDetails(_ location: Location) {
        coordinator.push(.restaurantDetails(location: location))
    }
    
    func presentDishInfoScreen(_ dish: Dish) {
        coordinator.presentSheet(.dishInfo(dish: dish))
    }
}
