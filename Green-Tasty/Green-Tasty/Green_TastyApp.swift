//
//  Green_TastyApp.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

@main
struct Green_TastyApp: App {
    var body: some Scene {
        WindowGroup {
//            AppCoordinatorView()
            MainScreen(viewModel: MainScreenViewModel(coordinator: AppCoordinator(), restaurantManager: LIVE_RestaurantManager()))
//            LocationScreen(viewModel: LocationScreenViewModel(restaurantId: "loc-1",
//                                                              coordinator: AppCoordinator(),
//                                                              restaurantManager: MOCK_RestaurantManager()),
//                           restaurant: Location(id: "",
//                                                name: "Starbucks",
//                                                address: "1 Deribasivska St, Odesa",
//                                                description: "",
//                                                photos: [""],
//                                                totalCapacity: 30,
//                                                averageOccupancy: 0.65,
//                                                imageUrl: "",
//                                                rating: 4.5,
//                                                timeFrom: "10:00",
//                                                timeTo: "18:00"))
        }
    }
}
