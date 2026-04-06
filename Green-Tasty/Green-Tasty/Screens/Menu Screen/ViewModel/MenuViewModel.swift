//
//  MenuViewModel.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 27.03.2026.
//

import Foundation

@Observable
@MainActor
final class MenuViewModel {
    let coordinator: AppCoordinator
    private let restaurantManager: RestaurantManagerProtocol
    
    var sortCriteria: SortByDish? = .popularity
    var selectedCourse: Courses? = .appetizers
    
    private var dishes: [Dish] = []
    var sortedDishes: [Dish] {
        var filtered = dishes
        
        if let course = selectedCourse {
            filtered = filtered.filter { dish in
                guard let category = dish.category?.uppercased() else { return false }
                return category.contains(course.sortingOption)
            }
        }
        
        if let criteria = sortCriteria {
            switch criteria {
            case .dietary:
                filtered.sort { dish1, dish2 in
                    let pref1 = dish1.dietaryPreference ?? ""
                    let pref2 = dish2.dietaryPreference ?? ""
                    return pref1 < pref2
                }
            case .price:
                filtered.sort { $0.price < $1.price }
            case .popularity:
                //TODO: - ASK ABOUT POPULAIRTY
                break
            }
        }
        
        return filtered
    }
    
    var isLoadingDishes = false
    
    init(coordinator: AppCoordinator, restaurantManager: RestaurantManagerProtocol) {
        self.coordinator = coordinator
        self.restaurantManager = restaurantManager
    }
    
    func fetchDishes() async {
        isLoadingDishes = true
        do {
            dishes = try await restaurantManager.getMenu()
            isLoadingDishes = false
        } catch {
            dishes = []
            isLoadingDishes = false
        }
    }
    
    func presentDishInfoScreen(_ dish: Dish) {
        coordinator.presentSheet(.dishInfo(dish: dish))
    }
}
