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
    let restaurantId: String
    var specialDishes: [Dish] = []
    var feedbacks: [Review] = []
    
    init(restaurantId: String, coordinator: AppCoordinator) {
        self.restaurantId = restaurantId
        self.coordinator = coordinator
        
        Task {
            await loadData()
        }
    }
    
    private func loadData() async {
            async let dishes = getSpecialDishes()
            async let reviews = getReviews()
            
            self.specialDishes = await dishes
            self.feedbacks = await reviews
        }
    
    private func getReviews() -> [Review] {
        return [
            Review(
                id: "1",
                rate: "5",
                comment: "Amazing service and very tasty food!",
                userName: "John Doe",
                userAvatarUrl: "https://images.unsplash.com/photo-1500648767791-00dcc994a43e",
                date: "2026-03-18T11:20:00Z",
                type: .serviceQuality,
                locationId: "loc-1"
            ),
            Review(
                id: "2",
                rate: "4",
                comment: "Nice place, but a bit noisy.",
                userName: "Anna Smith",
                userAvatarUrl: "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
                date: "2026-03-17T14:10:00Z",
                type: .serviceQuality,
                locationId: "loc-1"
            )
        ]
    }
    
    private func getSpecialDishes() -> [Dish] {
        return [
            .init(name: "Fresh 123 Mi4nt Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Straw43b5435erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Stra5wb345erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Strawbe567rry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh 123 M09int Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Stra9789wb5435erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Str354awb345erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Straw123be567rry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c")
        ]
    }
    
}
