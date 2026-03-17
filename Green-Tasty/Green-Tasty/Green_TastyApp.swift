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
            StartBookingScreen(viewModel: CheckTablesViewModel(restaurantManager: MOCK_RestaurantManager()))
        }
    }
}
