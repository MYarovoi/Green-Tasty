//
//  BookingResponse.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import Foundation

struct CreateBookingResponse: Codable {
    let message: String
    let data: BookingResponse
    let errors: String?
}

struct BookingResponse: Codable, Hashable {
    let reservationId: String
    let status: String
    let locationId: String
    let tableNumber: Int
    let date: String
    let timeFrom: String
    let timeTo: String
    let guestsNumber: Int
    let customerId: String
    let assignedWaiterId: String
}

struct BookingErrorResponse: Decodable {
    let message: String
}

enum BookingError: LocalizedError {
    case serverMessage(String)
    
    var errorDescription: String? {
        switch self {
        case .serverMessage(let message):
            return message
        }
    }
}
