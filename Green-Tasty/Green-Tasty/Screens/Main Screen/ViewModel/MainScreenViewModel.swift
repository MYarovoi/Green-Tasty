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

        let dishes = try? await dishesTask
        let locations = try? await locationsTask

        self.dishes = dishes ?? []
        self.locations = locations ?? []

        isLoadingDishes = false
        isLoadingLocations = false
    }

    func presentMenu() {
        coordinator.push(.menu(menuType: .menu, reservation: nil))
    }

    func presentRestaurantDetails(_ location: Location) {
        coordinator.push(.restaurantDetails(location: location))
    }

    func presentDishInfoScreen(locationId: String, dishId: String) {
        coordinator.presentSheet(.dishInfo(locationId: locationId, dishId: dishId))
    }
}
