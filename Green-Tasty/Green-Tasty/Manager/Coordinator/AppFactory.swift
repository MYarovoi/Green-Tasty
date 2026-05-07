//
//  AppFactory.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 16.03.2026.
//

import SwiftUI

struct AppFactory {
    let coordinator: AppCoordinator
    let authCoordinator: AuthCoordinator
    let sessionManager: SessionManager

    @ViewBuilder
    func makeView(for route: AppRoute) -> some View {
        switch route {
        case .login(let showRegistrationSuccess, let showPasswordResetSuccess, let showEmailChangeSuccess):
            makeLoginView(
                showRegistrationSuccess: showRegistrationSuccess,
                showPasswordResetSuccess: showPasswordResetSuccess,
                showEmailChangeSuccess: showEmailChangeSuccess
            )
            
        case .forgotPassword:
            makeForgotPasswordView()
            
        case .passwordResetEmailSent(let email):
            makePasswordResetEmailSentView(email: email)

        case .verificationCode(let context):
            makeVerificationCodeView(context: context)
            
        case .resetPassword(let email, let code):
            makeResetPasswordView(email: email, code: code)

        case .registration:
            makeRegistrationView()

        case .mainTabs:
            makeMainTabsView()

        case .menu(let menuType, let reservation):
            makeMenuView(menuType: menuType, reservation: reservation)

        case .restaurantDetails(let location):
            makeRestaurantDetailsView(location)

        case .availableTables:
            Text("Available Tables View")

        case .reservationForm(let reservationParameters):
            makeReservationView(with: reservationParameters)

        case .reservationSuccess(let bookingResponse, let viewModel):
            makeConfirmationView(with: bookingResponse, viewModel: viewModel)
            
        case .giveFeedback(
            let reservationId,
            let reservationStatus,
            let locationId,
            let serviceFeedbackId,
            let cuisineFeedbackId
        ):
            makeGiveFeedbackView(
                reservationId: reservationId,
                reservationStatus: reservationStatus,
                locationId: locationId,
                serviceFeedbackId: serviceFeedbackId,
                cuisineFeedbackId: cuisineFeedbackId
            )

        case .editReservation(let reservation):
            makeEditReservationView(with: reservation)

        case .reservations:
            makeReservationsView()

        case .profile:
            makeProfileView()

        case .cart:
            Text("Cart View")
        case .dishInfo(let dish):
            makeDishInfoScreen(dish)
        }
    }

    private func makeLoginView(
        showRegistrationSuccess: Bool,
        showPasswordResetSuccess: Bool,
        showEmailChangeSuccess: Bool
    ) -> some View {
        let viewModel = LoginViewModel(
            authManager: LiveAuthManager(),
            validator: LoginValidator(),
            sessionManager: sessionManager,
            authCoordinator: authCoordinator,
            showsRegistrationSuccessBanner: showRegistrationSuccess,
            showsPasswordResetSuccessBanner: showPasswordResetSuccess,
            showsEmailChangeSuccessBanner: showEmailChangeSuccess
        )

        return LoginView(viewModel: viewModel)
    }

    private func makeVerificationCodeView(context: VerificationContext) -> some View {
        let viewModel = VerificationCodeViewModel(
            context: context,
            authManager: LiveAuthManager(),
            authCoordinator: authCoordinator
        )

        return VerificationCodeView(viewModel: viewModel)
    }

    private func makeRegistrationView() -> some View {
        let viewModel = CreateAccountViewModel(
            authManager: LiveAuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: authCoordinator
        )

        return CreateAccountView(viewModel: viewModel)
    }
    
    private func makeForgotPasswordView() -> some View {
        let viewModel = ForgotPasswordViewModel(
            authManager: LiveAuthManager(),
            validator: LoginValidator(),
            authCoordinator: authCoordinator
        )

        return ForgotPasswordView(viewModel: viewModel)
    }

    private func makePasswordResetEmailSentView(email: String) -> some View {
        let viewModel = PasswordResetEmailSentViewModel(
            email: email,
            authCoordinator: authCoordinator
        )

        return PasswordResetEmailSentView(viewModel: viewModel)
    }

    private func makeResetPasswordView(email: String, code: String) -> some View {
        let viewModel = ResetPasswordViewModel(
            email: email,
            code: code,
            authManager: LiveAuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: authCoordinator
        )

        return ResetPasswordView(viewModel: viewModel)
    }

    private func makeMainTabsView() -> some View {
        MainTabsContainerView(
            homeViewModel: MainScreenViewModel(coordinator: coordinator, restaurantManager: LiveRestaurantManager(sessionManager: sessionManager)),
            bookingViewModel: CheckTablesViewModel(
                restaurantManager: LiveRestaurantManager(sessionManager: sessionManager),
                coordinator: coordinator
            ),
            reservationsViewModel: ReservationsViewModel(
                coordinator: coordinator,
                reservationsManager: LiveReservationsManager(
                    sessionManager: sessionManager,
                    restaurantManager: LiveRestaurantManager(sessionManager: sessionManager)
                ),
                feedbackManager: LiveFeedbackManager(sessionManager: sessionManager)
            ),
            profileViewModel: ProfileViewModel(
                sessionManager: sessionManager,
                authCoordinator: authCoordinator,
                validator: ProfileValidator(),
                profileManager: LiveProfileManager(sessionManager: sessionManager)
            )
        )
    }
    
    private func makeReservationView(with parameters: ReservationParameters) -> some View {
        let viewModel = BookTableViewModel(
            bookingManager: LiveBookingManager(sessionManager: sessionManager),
            coordinator: coordinator,
            parameters: parameters
        )

        return ReservationScreen(viewModel: viewModel)
    }

    private func makeConfirmationView(with bookingResponse: BookingResponse, viewModel: BookTableViewModel) -> some View {
        return ConfirmationScreen(viewModel: viewModel, bookingResponse: bookingResponse)
    }

    private func makeMenuView(menuType: MenuType, reservation: ReservationItem?) -> some View {
        let vm = MenuViewModel(coordinator: coordinator, restaurantManager: LiveRestaurantManager(sessionManager: sessionManager))
        return MenuScreen(viewModel: vm, menuType: menuType, reservation: reservation)
    }

    private func makeRestaurantDetailsView(_ location: Location) -> some View {
        let vm = LocationScreenViewModel(restaurantId: location.id, coordinator: coordinator, restaurantManager: LiveRestaurantManager(sessionManager: sessionManager))
        return LocationScreen(viewModel: vm, restaurant: location)
    }
    
    private func makeGiveFeedbackView(
        reservationId: String,
        reservationStatus: String,
        locationId: String?,
        serviceFeedbackId: String?,
        cuisineFeedbackId: String?
    ) -> some View {
        let viewModel = FeedbackViewModel(
            feedbackManager: LiveFeedbackManager(sessionManager: sessionManager),
            coordinator: coordinator,
            reservationId: reservationId,
            reservationStatus: reservationStatus,
            locationId: locationId,
            serviceFeedbackId: serviceFeedbackId,
            cuisineFeedbackId: cuisineFeedbackId
        )

        return GiveFeedbackView(viewModel: viewModel)
    }
    
    private func makeEditReservationView(with reservation: ReservationItem) -> some View {
        let restaurantManager = LiveRestaurantManager(sessionManager: sessionManager)

        let viewModel = EditReservationViewModel(
            reservation: reservation,
            restaurantManager: restaurantManager,
            reservationsManager: LiveReservationsManager(
                sessionManager: sessionManager,
                restaurantManager: restaurantManager
            ),
            coordinator: coordinator
        )

        return EditReservationView(viewModel: viewModel)
    }

    private func makeReservationsView() -> some View {
        let viewModel = ReservationsViewModel(
            coordinator: coordinator,
            reservationsManager: LiveReservationsManager(
                sessionManager: sessionManager,
                restaurantManager: LiveRestaurantManager(sessionManager: sessionManager)
            ),
            feedbackManager: LiveFeedbackManager(sessionManager: sessionManager)
        )

        return ReservationsView(viewModel: viewModel)
    }

    private func makeDishInfoScreen(_ dish: Dish) -> some View {
        // TODO: - will be changed on Dish struct once it will be ready on BE side
        return DishInfoScreen(coordinator: coordinator,
                              dishImage: dish.imageUrl,
                              dishName: dish.name,
                              dishDescription: "Strawberries, spinach, mint leaves, feta or goat cheese, walnuts, balsamic glaze, poppy seeds.",
                              calories: "657",
                              protein: "100 - 120",
                              fats: "220 - 300",
                              carbohydrates: "100 - 200",
                              vitamins: "Vitamin C, Vitamin A, calcium, and iron.",
                              price: 13,
                              weight: 378)
    }
    
    private func makeProfileView() -> some View {
        let viewModel = ProfileViewModel(
            sessionManager: sessionManager,
            authCoordinator: authCoordinator,
            validator: ProfileValidator(),
            profileManager: LiveProfileManager(sessionManager: sessionManager)
        )

        return ProfileView(viewModel: viewModel)
    }
}

private struct MainTabsContainerView: View {
    @State private var selectedTab: MainTab = .home
    @State private var homeViewModel: MainScreenViewModel
    @State private var bookingViewModel: CheckTablesViewModel
    @State private var reservationsViewModel: ReservationsViewModel
    @State private var profileViewModel: ProfileViewModel

    init(
        homeViewModel: MainScreenViewModel,
        bookingViewModel: CheckTablesViewModel,
        reservationsViewModel: ReservationsViewModel,
        profileViewModel: ProfileViewModel
    ) {
        self.homeViewModel = homeViewModel
        self.bookingViewModel = bookingViewModel
        self.reservationsViewModel = reservationsViewModel
        self.profileViewModel = profileViewModel
    }

    var body: some View {
        MainTabView(
            selectedTab: $selectedTab,
            homeViewModel: homeViewModel,
            bookingViewModel: bookingViewModel,
            reservationsViewModel: reservationsViewModel,
            profileViewModel: profileViewModel
        )
    }
}
