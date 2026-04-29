//
//  ReservationParametrs.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 18.03.2026.
//

import Foundation

struct ReservationParameters: Hashable, Codable {
    let table: TableAvailability
    let date: String
    let guestsNumber: Int
    let timeFrom: String
    var timeTo: String
}
