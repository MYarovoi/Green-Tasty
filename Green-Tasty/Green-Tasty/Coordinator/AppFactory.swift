//
//  AppFactory.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 16.03.2026.
//

import SwiftUI

struct AppFactory {
    let coordinator: AppCoordinator
    let sessionManager: SessionManager
    
    @ViewBuilder
    func makeView(for route: AppRoute) -> some View {
        switch route {
        case .login:
            makeLoginView()
            
        case .registration:
            makeRegistrationView()
            
        case .mainTabs:
            makeMainTabsView()
            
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
            
        case .reservations:
            Text("Reservations View")
            
        case .profile:
            Text("Profile View")
            
        case .cart:
            Text("Cart View")
        }
    }
    
    private func makeLoginView() -> some View {
        let viewModel = LoginViewModel(
            authManager: MOCK_AuthManager(),
            validator: LoginValidator(),
            sessionManager: sessionManager
        )
        
        viewModel.onRegisterTapped = {
            coordinator.push(.registration)
        }
        
        viewModel.onLoginSuccess = {
            coordinator.setRoot(.mainTabs)
        }
        
        return LoginView(viewModel: viewModel)
    }
    
    private func makeRegistrationView() -> some View {
        let viewModel = CreateAccountViewModel(
            authManager: MOCK_AuthManager(),
            validator: RegistrationValidator()
        )
        
        viewModel.onLoginTapped = {
            coordinator.pop()
        }
        
        viewModel.onRegistrationSuccess = {
            coordinator.setRoot(.login)
        }
        
        return CreateAccountView(viewModel: viewModel)
    }
    
    private func makeMainTabsView() -> some View {
        MainTabsContainerView(
            makeBookingViewModel: {
                BookingViewModel(restaurantManager: MOCK_RestaurantManager())
            }
        )
    }
}



private struct MainTabsContainerView: View {
    @State private var selectedTab: MainTab = .home
    let makeBookingViewModel: () -> BookingViewModel
    
    var body: some View {
        MainTabView(
            selectedTab: $selectedTab,
            makeBookingViewModel: makeBookingViewModel
        )
    }
}
