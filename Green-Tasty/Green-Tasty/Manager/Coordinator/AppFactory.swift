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
        case .login(let showRegistrationSuccess):
            makeLoginView(showRegistrationSuccess: showRegistrationSuccess)
            
        case .verificationCode(let context):
            makeVerificationCodeView(context: context)
            
        case .registration:
            makeRegistrationView()
            
        case .mainTabs:
            makeMainTabsView()
            
        case .menu:
            makeMenuView()
            
        case .restaurantDetails(let location):
            makeRestaurantDetailsView(location)
            
        case .availableTables:
            Text("Available Tables View")
            
        case .reservationForm(let reservationParameters):
            makeReservationView(with: reservationParameters)
            
        case .reservationSuccess(let bookingResponse, let reservationParameters):
            makeConfirmationView(with: bookingResponse, parameters: reservationParameters)
            
        case .reservations:
            Text("Reservations View")
            
        case .profile:
            Text("Profile View")
            
        case .cart:
            Text("Cart View")
        }
    }
    
    private func makeLoginView(showRegistrationSuccess: Bool) -> some View {
        let viewModel = LoginViewModel(
            authManager: MOCK_AuthManager(),
            validator: LoginValidator(),
            sessionManager: sessionManager,
            coordinator: coordinator,
            showsRegistrationSuccessBanner: showRegistrationSuccess
        )
        
        return LoginView(viewModel: viewModel)
    }
    
    private func makeVerificationCodeView(context: VerificationContext) -> some View {
         let viewModel = VerificationCodeViewModel(
            email: context.email,
            coordinator: coordinator
            )
        
        return VerificationCodeView(viewModel: viewModel)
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
                CheckTablesViewModel(restaurantManager: LIVE_RestaurantManager(),
                                     coordinator: coordinator)
            }
        )
    }
    
    private func makeReservationView(with parameters: ReservationParameters) -> some View {
        let viewModel = BookTableViewModel(bookingManager: LIVE_BookingManager(),
                                           coordinator: coordinator,
                                           table: parameters.table,
                                           date: parameters.date,
                                           guestCount: parameters.guestsNumber,
                                           timeFrom: parameters.timeFrom)
        
        return ReservationScreen(viewModel: viewModel, table: parameters.table)
    }
    
    private func makeConfirmationView(with bookingResponse: BookingResponse, parameters: ReservationParameters) -> some View {
        let viewModel = BookTableViewModel(bookingManager: LIVE_BookingManager(),
                                           coordinator: coordinator,
                                           table: parameters.table,
                                           date: parameters.date,
                                           guestCount: parameters.guestsNumber,
                                           timeFrom: parameters.timeFrom)
        
        return ConfirmationScreen(viewModel: viewModel, bookingResponse: bookingResponse)
    }
    
    private func makeMenuView() -> some View {
        let vm = MenuViewModel(coordinator: AppCoordinator())
        return MenuScreen(viewModel: vm)
    }
    
    private func makeRestaurantDetailsView(_ location: Location) -> some View {
        let vm = LocationScreenViewModel(restaurantId: location.id, coordinator: coordinator)
        return LocationScreen(viewModel: vm, restaurant: location)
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
