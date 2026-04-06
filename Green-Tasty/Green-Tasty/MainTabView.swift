//
//  MainTabView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import SwiftUI

struct MainTabView: View {
    @Binding var selectedTab: MainTab
    let homeViewModel: MainScreenViewModel
    let bookingViewModel: CheckTablesViewModel
    let reservationsViewModel: ReservationsViewModel
    let sessionManager: SessionManager
    
    var body: some View {
        TabView(selection: $selectedTab) {
            MainScreen(viewModel: homeViewModel)
                .tabItem {
                    Label {
                       Text("Home")
                    } icon: {
                        Image("home-tab")
                    }
                }
                .tag(MainTab.home)
            
            StartBookingScreen(viewModel: bookingViewModel)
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
            
            ReservationsView(viewModel: reservationsViewModel)
                .tabItem {
                    Label {
                        Text("Reservations")
                    } icon: {
                        Image("reservation-tab")
                    }
                }
                .tag(MainTab.reservations)
            
            ProfileView(
                viewModel: ProfileViewModel(
                    sessionManager: sessionManager,
                    validator: ProfileValidator(),
                    profileManager: LIVE_ProfileManager(),
                    firstName: sessionManager.session?.user.firstName ?? "",
                    lastName: sessionManager.session?.user.lastName ?? ""
                )
            )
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
