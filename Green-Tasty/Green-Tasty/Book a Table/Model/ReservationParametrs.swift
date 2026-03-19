//
//  ReservationParametrs.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 18.03.2026.
//

import Foundation

struct ReservationParameters: Hashable {
    let table: TableAvailability
    let date: String
    let guestCount: Int
    let timeFrom: String
}
