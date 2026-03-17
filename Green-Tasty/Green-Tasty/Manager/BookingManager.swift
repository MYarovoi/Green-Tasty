//
//  BookingManager.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import Foundation

protocol BookingManagerProtocol {
    func bookTable(locationId: String, tableNumber: String, date: String, guestNumber: String, timeFrom: String) async throws -> BookingResponse
}

final class MOCK_BookingManager: BookingManagerProtocol {
    func bookTable(locationId: String, tableNumber: String, date: String, guestNumber: String, timeFrom: String) async throws -> BookingResponse {
        guard let url = Bundle.main.url(forResource: "booking_response", withExtension: "json") else {
            throw URLError(.fileDoesNotExist)
        }
        
        let data = try Data(contentsOf: url)
        let reservation = try JSONDecoder().decode(BookingResponse.self, from: data)
        
        return reservation
    }
}
