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
    case reservationForm(restaurantId: String, tableNumber: String, date: String, guestCount: Int, timeFrom: String, restaurantAdress: String, availabeSlots: [String])
    case reservationSuccess
    case reservations
    case profile
    case cart
}
