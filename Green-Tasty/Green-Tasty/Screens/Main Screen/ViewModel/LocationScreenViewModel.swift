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
    var selectedTab: CommentSelection = .cuisine

    private(set) var restaurant: Location?
    private(set) var specialDishes: [Dish] = []
    private(set) var allFeedbacks: [Feedback] = []

    var isLoadingDishes = false

    var feedbacks: [Feedback] {
        let filtered = allFeedbacks.filter { feedback in
            feedback.type == selectedTab.rawValue
        }

        return filtered.sorted { (feedback1: Feedback, feedback2: Feedback) in
            switch sortCriteria {
            case .topRatedFirst:
                return feedback1.rate > feedback2.rate
            case .lowRatedFirst:
                return feedback1.rate < feedback2.rate
            case .newestFirst:
                return (feedback1.date ?? "") > (feedback2.date ?? "")
            case .oldestFirst:
                return (feedback1.date ?? "") < (feedback2.date ?? "")
            }
        }
    }

    init(restaurantId: String, coordinator: AppCoordinator, restaurantManager: RestaurantManagerProtocol) {
        self.restaurantId = restaurantId
        self.coordinator = coordinator
        self.restaurantManager = restaurantManager
    }

    func fetchData() async {
        isLoadingDishes = true

        async let restaurantTask = restaurantManager.getLocationDetails(locationId: restaurantId)
        async let dishesTask = restaurantManager.getListOfSpecialDishes(locationId: restaurantId)
        async let feedbacksTask = restaurantManager.getFeedbacks(locationId: restaurantId)

        let restaurant = try? await restaurantTask
        let dishes = try? await dishesTask
        let feedbacks = try? await feedbacksTask

        self.restaurant = restaurant
        self.specialDishes = dishes ?? []
        self.allFeedbacks = feedbacks ?? []

        isLoadingDishes = false
    }

    func presentDishInfoScreen(locationId: String, dishId: String) {
        coordinator.presentSheet(.dishInfo(locationId: locationId, dishId: dishId))
    }
}
