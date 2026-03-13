//
//  MainTabView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

// temporary tab view
import SwiftUI

struct MainTabView: View {
    @Binding var selectedTab: MainTab
    let makeBookingViewModel: () -> BookingViewModel
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Text("Home View")
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(MainTab.home)
            
            StartBookingScreen(viewModel: makeBookingViewModel())
                .tabItem {
                    Label("Book a Table", systemImage: "square.and.pencil")
                }
                .tag(MainTab.bookTable)
            
            Text("Cart View")
                .tabItem {
                    Label("Cart", systemImage: "cart")
                }
                .tag(MainTab.cart)
            
            Text("Reservations View")
                .tabItem {
                    Label("Reservations", systemImage: "calendar")
                }
                .tag(MainTab.reservations)
            
            Text("Profile View")
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(MainTab.profile)
        }
    }
}
