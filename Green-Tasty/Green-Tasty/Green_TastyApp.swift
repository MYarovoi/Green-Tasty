//
//  Green_TastyApp.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

@main
struct Green_TastyApp: App {
    init() {
        setupUI()
    }
    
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
    
    private func setupUI() {
        let tabBarAppearance = UITabBarAppearance()
        tabBarAppearance.configureWithOpaqueBackground()
        tabBarAppearance.backgroundColor = UIColor(named: "NeutralNeutral 0")
        tabBarAppearance.shadowColor = UIColor(named: "NeutralNeutral 200")
        
        UITabBar.appearance().standardAppearance = tabBarAppearance
        UITabBar.appearance().scrollEdgeAppearance = tabBarAppearance
        UITabBar.appearance().tintColor = UIColor(named: "Green200")
        UITabBar.appearance().unselectedItemTintColor = UIColor(named: "Neutral600")
    }
}
