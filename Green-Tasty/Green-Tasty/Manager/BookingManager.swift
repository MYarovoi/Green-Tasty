//
//  BookingManager.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import Foundation

protocol BookingManagerProtocol {
    func bookTable(locationId: String, tableNumber: String, date: String, guestNumber: String, timeFrom: String) async throws
}

final class MOCK_BookingManager: BookingManagerProtocol {
    func bookTable(locationId: String, tableNumber: String, date: String, guestNumber: String, timeFrom: String) {
        
    }
}
