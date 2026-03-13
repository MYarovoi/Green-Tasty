//
//  AppCoordinatorView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import SwiftUI

struct AppCoordinatorView: View {
    @StateObject private var coordinator = AppCoordinator()
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            rootView
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .login:
                        LoginView(
                            viewModel: makeLoginViewModel()
                        )
                        
                    case .registration:
                        CreateAccountView(
                            viewModel: makeCreateAccountViewModel()
                        )
                        
                    case .home:
                        MainTabView(
                            selectedTab: $coordinator.selectedTab,
                            makeBookingViewModel: makeBookingViewModel
                        )
                        
                    case .menu:
                        Text("Menu View")
                        
                    case .restaurantDetails(let id):
                        Text("Restaurant details: \(id)")
                        
                    case .availableTables:
                        Text("Available Tables View")
                        
                    case .reservationForm:
                        Text("Reservation Form View")
                        
                    case .reservationSuccess:
                        Text("Reservation Success View")
                        
                    case .reservation:
                        Text("Reservations View")
                        
                    case .profile:
                        Text("Profile View")
                        
                    case .cart:
                        Text("Cart View")
                    }
                }
        }
    }
    
    @ViewBuilder
    private var rootView: some View {
        switch coordinator.root {
        case .login:
            LoginView(
                viewModel: makeLoginViewModel()
            )
            
        case .mainTabs:
            MainTabView(
                selectedTab: $coordinator.selectedTab,
                makeBookingViewModel: makeBookingViewModel
            )
        }
    }
    
    private func makeCreateAccountViewModel() -> CreateAccountViewModel {
        let viewModel = CreateAccountViewModel()
        
        viewModel.onLoginTapped = {
            coordinator.pop()
        }
        
        viewModel.onRegistrationSuccess = {
            coordinator.showMainTabs()
        }
        
        return viewModel
    }
    
    private func makeLoginViewModel() -> LoginViewModel {
        let viewModel = LoginViewModel()
        
        viewModel.onRegisterTapped = {
            coordinator.push(.registration)
        }
        
        viewModel.onLoginSuccess = {
            coordinator.showMainTabs()
        }
        
        return viewModel
    }
    
    func makeBookingViewModel() -> BookingViewModel {
        BookingViewModel(
            restaurantManager: MOCK_RestaurantManager()
        )
    }
    
}
