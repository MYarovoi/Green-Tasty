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
            
        case .reservationForm(let restaurantId, let tableNumber, let date, let guestCount, let timeFrom, let restaurantAdress, let availabeSlots):
            let parameters = ReservationParameters(restaurantId: restaurantId,
                                                   tableNumber: tableNumber,
                                                   date: date,
                                                   guestCount: guestCount,
                                                   timeFrom: timeFrom,
                                                   restaurantAddress: restaurantAdress,
                                                   availableSlots: availabeSlots)
            
            makeReservationView(with: parameters)
            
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
            sessionManager: sessionManager,
            coordinator: coordinator
        )
        
        return LoginView(viewModel: viewModel)
    }
    
    private func makeRegistrationView() -> some View {
        let viewModel = CreateAccountViewModel(
            authManager: MOCK_AuthManager(),
            validator: RegistrationValidator(),
            coordinator: coordinator
        )
        
        return CreateAccountView(viewModel: viewModel)
    }
    
    private func makeMainTabsView() -> some View {
        MainTabsContainerView(
            makeBookingViewModel: {
                CheckTablesViewModel(restaurantManager: MOCK_RestaurantManager(),
                                     coordinator: coordinator)
            }
        )
    }
    
    private func makeReservationView(with parameters: ReservationParameters) -> some View {
        let viewModel = BookTableViewModel(bookingManager: MOCK_BookingManager(),
                                           coordinator: coordinator,
                                           restaurantId: parameters.restaurantId,
                                           tableNumber: parameters.tableNumber,
                                           date: parameters.date,
                                           guestCount: parameters.guestCount,
                                           timeFrom: parameters.timeFrom)
        
        return ReservationScreen(viewModel: viewModel,
                                 restaurantAdress: parameters.restaurantAddress,
                                 availabeSlots: parameters.availableSlots)
    }
}

private struct MainTabsContainerView: View {
    @State private var selectedTab: MainTab = .home
    let makeBookingViewModel: () -> CheckTablesViewModel
    
    var body: some View {
        MainTabView(
            selectedTab: $selectedTab,
            makeBookingViewModel: makeBookingViewModel
        )
    }
}
