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
    let errors: [String: String]?
}

struct BookingResponse: Codable, Hashable {
    let reservationId: String
    let customerId: String
    let locationId: String
    let tableNumber: Int
    let date: String
    let timeFrom: String
    let timeTo: String
    let guestsNumber: Int
    let status: String
    let assignedWaiterId: String
}

struct BookingErrorResponse: Decodable {
    let message: String
}

enum BookingError: LocalizedError {
    case serverMessage(String)

    var errorDescription: String? {
        switch self {
        case let .serverMessage(message):
            return message
        }
    }
}
