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
    let coordinator: AppCoordinator
    
    init(coordinator: AppCoordinator) {
        self.coordinator = coordinator
    }
    
    func presentMenu() {
        coordinator.push(.menu)
    }
    
    func presentRestaurantDetails(_ location: Location) {
        coordinator.push(.restaurantDetails(location: location))
    }
    
    var dishes: [Dish] = [
        .init(name: "Fresh 123 Mi4nt Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Straw43b5435erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Stra5wb345erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Strawbe567rry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh 123 M09int Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Stra9789wb5435erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Str354awb345erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Straw123be567rry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c")
    ]
    
    var locations: [Location] = [
        Location(
            id: "1",
            name: "Green & Tasty Tbilisi",
            address: "Rustaveli Ave 10, Tbilisi",
            description: "A modern restaurant offering fresh, locally sourced dishes with a focus on healthy eating.",
            photos: [
                "https://images.unsplash.com/photo-1552566626-52f8b828add9?w=800",
                "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800"
            ],
            totalCapacity: "120",
            averageOccupancy: "0.65",
            imageUrl: "https://images.unsplash.com/photo-1552566626-52f8b828add9?w=800",
            rating: "4.7"
        ),
        
        Location(
            id: "2",
            name: "Green & Tasty Batumi",
            address: "Batumi Blvd 5, Batumi",
            description: "Cozy seaside restaurant with organic меню and vegan-friendly options.",
            photos: [
                "https://images.unsplash.com/photo-1544148103-0773bf10d330?w=800",
                "https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=800"
            ],
            totalCapacity: "90",
            averageOccupancy: "0.55",
            imageUrl: "https://images.unsplash.com/photo-1544148103-0773bf10d330?w=800",
            rating: "4.5"
        ),
        
        Location(
            id: "3",
            name: "Green & Tasty Kutaisi",
            address: "David Agmashenebeli St 22, Kutaisi",
            description: "Family-friendly restaurant with a mix of traditional Georgian and modern dishes.",
            photos: [
                "https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=800",
                "https://images.unsplash.com/photo-1498654896293-37aacf113fd9?w=800"
            ],
            totalCapacity: "70",
            averageOccupancy: "0.48",
            imageUrl: "https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=800",
            rating: "4.3"
        ),
        
        Location(
            id: "4",
            name: "Green & Tasty Tashkent",
            address: "Amir Temur Ave 15, Tashkent",
            description: "Stylish urban ресторан with healthy bowls, smoothies and seasonal меню.",
            photos: [
                "https://images.unsplash.com/photo-1466978913421-dad2ebd01d17?w=800",
                "https://images.unsplash.com/photo-1528605248644-14dd04022da1?w=800"
            ],
            totalCapacity: "110",
            averageOccupancy: "0.72",
            imageUrl: "https://images.unsplash.com/photo-1466978913421-dad2ebd01d17?w=800",
            rating: "4.8"
        ),
        
        Location(
            id: "5",
            name: "Green & Tasty Kyiv",
            address: "Khreshchatyk St 18, Kyiv",
            description: "Contemporary restaurant with focus on sustainability and local фермерские продукты.",
            photos: [
                "https://images.unsplash.com/photo-1514517220031-1f0b2c7d9a63?w=800",
                "https://images.unsplash.com/photo-1508424757105-b6d5ad9329d0?w=800"
            ],
            totalCapacity: "130",
            averageOccupancy: "0.60",
            imageUrl: "https://images.unsplash.com/photo-1514517220031-1f0b2c7d9a63?w=800",
            rating: "4.6"
        )
    ]
    
    var reviews: [Review] = [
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
