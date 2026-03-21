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
    
    // MARK: - Formatted Properties
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.timeZone = TimeZone.current
        
        guard let parsedDate = formatter.date(from: date) else {
            return date
        }
        
        let displayFormatter = DateFormatter()
        displayFormatter.dateStyle = .long
        displayFormatter.timeZone = TimeZone.current
        displayFormatter.locale = Locale(identifier: "en_US")
        
        return displayFormatter.string(from: parsedDate)
    }
    
    var bookingInterval: String {
        guard let startTime = timeFrom.toDate() else {
            return ""
        }
        
        let endTime = Calendar.current.date(byAdding: .minute, value: 90, to: startTime) ?? startTime
        
        return "\(startTime.toString) - \(endTime.toString)"
    }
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
