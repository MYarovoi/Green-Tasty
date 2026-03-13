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
    case home
    case menu
    case restaurantDetails(id: Int)
    case availableTables
    case reservationForm
    case reservationSuccess
    case reservation
    case profile
    case cart
}
