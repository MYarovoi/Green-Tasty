//
//  AppRoute.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import Foundation

enum AppRoute: Hashable {
    case login
    case registration
    case mainTabs
    case menu
    case restaurantDetails(id: Int)
    case availableTables
    case reservationForm(reservationParameters: ReservationParameters)
    case reservationSuccess(bookingResponse: BookingResponse, viewModel: BookTableViewModel)
    case reservations
    case profile
    case cart
}
