//
//  ReservationParametrs.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 18.03.2026.
//

import Foundation

struct ReservationParameters {
    let restaurantId: String
    let tableNumber: String
    let date: String
    let guestCount: Int
    let timeFrom: String
    let restaurantAddress: String
    let availableSlots: [String]
}
