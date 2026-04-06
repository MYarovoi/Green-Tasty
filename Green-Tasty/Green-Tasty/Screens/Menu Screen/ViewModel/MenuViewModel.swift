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
    var sortCriteria: SortByDish? = .popularity
    var selectedCourse: Courses? = .appetizers
    
    let coordinator: AppCoordinator
    
    var dishes: [Dish] = []
    var isLoadingDishes = false
    
    init(coordinator: AppCoordinator) {
        self.coordinator = coordinator
        
        Task {
            await loadData()
        }
    }
    
    private func loadData() async {
        isLoadingDishes = true
        let dishes = await fetchDishes()
        self.dishes = dishes
        isLoadingDishes = false
    }
    
    private func fetchDishes() async -> [Dish] {
        return [
            .init(name: "Fresh 123 Mi4nt Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Straw43b5435erry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Stra5wb345erry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Strawbe567rry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh 123 M09int Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Stra9789wb5435erry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Str354awb345erry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Straw123be567rry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c")
        ]
    }
    
    func presentDishInfoScreen(_ dish: Dish) {
        coordinator.presentSheet(.dishInfo(dish: dish))
    }
}
