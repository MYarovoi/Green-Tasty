//
//  LocationScreenViewModel.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 27.03.2026.
//

import Foundation

@MainActor
@Observable
final class LocationScreenViewModel {
    let coordinator: AppCoordinator
    private let restaurantManager: RestaurantManagerProtocol
    
    let restaurantId: String
    var sortCriteria: SortByComments = .topRatedFirst
    var selectedTab: Tab = .cuisine
    
    private(set) var specialDishes: [Dish] = []
    private(set) var feedbacks: [Feedback] = []
    
    init(restaurantId: String, coordinator: AppCoordinator, restaurantManager: RestaurantManagerProtocol) {
        self.restaurantId = restaurantId
        self.coordinator = coordinator
        self.restaurantManager = restaurantManager
    }
    
    func fetchData() async {
        async let dishesTask = restaurantManager.getListOfSpecialDishes(locationId: restaurantId)
        async let feedbacksTask = restaurantManager.getFeedbacks(locationId: restaurantId, sort: sortCriteria.requestParameter, type: selectedTab.requestParameter)

        do {
            let (dishes, feedbacks) = try await (dishesTask, feedbacksTask)
            self.specialDishes = dishes
            self.feedbacks = feedbacks
        } catch {
            self.specialDishes = []
            self.feedbacks = []
        }
    }
}
