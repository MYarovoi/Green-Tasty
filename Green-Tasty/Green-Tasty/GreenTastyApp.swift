//
//  Green_TastyApp.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

@main
struct GreenTastyApp: App {
    init() {
        setupUI()
    }

    var body: some Scene {
        WindowGroup {
//            AppCoordinatorView()
            ContentView()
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
