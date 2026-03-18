//
//  MainTabView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import SwiftUI

struct MainTabView: View {
    @Binding var selectedTab: MainTab
    let makeBookingViewModel: () -> CheckTablesViewModel
    
    init(
        selectedTab: Binding<MainTab>,
        makeBookingViewModel: @escaping () -> CheckTablesViewModel
    ) {
        self._selectedTab = selectedTab
        self.makeBookingViewModel = makeBookingViewModel
        
        let tabBarAppearance = UITabBarAppearance()
        tabBarAppearance.configureWithOpaqueBackground()
        tabBarAppearance.backgroundColor = UIColor(named: "NeutralNeutral 0")
        tabBarAppearance.shadowColor = UIColor(named: "NeutralNeutral 200")
        
        UITabBar.appearance().standardAppearance = tabBarAppearance
        UITabBar.appearance().scrollEdgeAppearance = tabBarAppearance
        UITabBar.appearance().tintColor = UIColor(named: "Green200")
        UITabBar.appearance().unselectedItemTintColor = UIColor(named: "Neutral600")
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Text("Home View")
                .tabItem {
                    Label {
                       Text("Home")
                    } icon: {
                        Image("home-tab")
                    }
                }
                .tag(MainTab.home)
            
            StartBookingScreen(viewModel: makeBookingViewModel())
                .tabItem {
                    Label {
                        Text("Book a Table")
                    } icon: {
                        Image("book-a-table-tab")
                    }
                }
                .tag(MainTab.bookTable)
            
            Text("Cart View")
                .tabItem {
                    Label {
                        Text("Cart")
                    } icon: {
                        Image("cart-tab")
                    }
                }
                .tag(MainTab.cart)
            
            Text("Reservations View")
                .tabItem {
                    Label {
                        Text("Reservations")
                    } icon: {
                        Image("reservation-tab")
                    }
                }
                .tag(MainTab.reservations)
            
            Text("Profile View")
                .tabItem {
                    Label {
                        Text("Profile")
                    } icon: {
                        Image("profile-tab")
                    }
                }
                .tag(MainTab.profile)
        }
        .tint(Color("Green200"))
    }
}
