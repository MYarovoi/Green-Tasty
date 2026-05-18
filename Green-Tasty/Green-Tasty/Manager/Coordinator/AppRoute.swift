//
//  AppRoute.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import Foundation

enum AppRoute: Hashable {
    case login(
        showRegistrationSuccess: Bool = false,
        showPasswordResetSuccess: Bool = false,
        showEmailChangeSuccess: Bool = false
    )
    case registration
    case forgotPassword
    case passwordResetEmailSent(email: String)
    case verificationCode(context: VerificationContext)
    case resetPassword(email: String, code: String)
    case mainTabs
    case menu(menuType: MenuType, reservation: ReservationItem?)
    case restaurantDetails(location: Location)
    case availableTables
    case reservationForm(reservationParameters: ReservationParameters)
    case reservationSuccess(bookingResponse: BookingResponse, viewModel: BookTableViewModel)
    case giveFeedback(
        reservationId: String,
        reservationStatus: String,
        locationId: String?,
        serviceFeedbackId: String?,
        cuisineFeedbackId: String?
    )
    case editReservation(reservation: ReservationItem)
    case dishInfo(locationId: String, dishId: String)
    case reservations
    case profile
    case cart
}
