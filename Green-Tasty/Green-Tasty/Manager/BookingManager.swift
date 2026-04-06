//
//  BookingManager.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import Foundation

protocol BookingManagerProtocol {
    func bookTable(with parameter: ReservationParameters) async throws -> BookingResponse
    func cancelReservation(reservationId: String) async throws
}

final class MOCK_BookingManager: BookingManagerProtocol {
    func bookTable(with parameter: ReservationParameters) async throws -> BookingResponse {
        guard let url = Bundle.main.url(forResource: "booking_response", withExtension: "json") else {
            throw URLError(.fileDoesNotExist)
        }
        
        let data = try Data(contentsOf: url)
        let reservation = try JSONDecoder().decode(CreateBookingResponse.self, from: data)
        
        return reservation.data
    }
    
    func cancelReservation(reservationId: String) async throws {
           guard let url = Bundle.main.url(forResource: "cancelation_response", withExtension: "json") else {
               throw URLError(.fileDoesNotExist)
           }
           
           let data = try Data(contentsOf: url)
           _ = try JSONDecoder().decode(CancelationResponse.self, from: data)
       }
}

final class LIVE_BookingManager: BookingManagerProtocol {
    let accessToken: String
    
    init(accessToken: String) {
        self.accessToken = accessToken
    }
    
    func bookTable(with parameter: ReservationParameters) async throws -> BookingResponse {
        guard let url = URL(string: "https://akt3upsgwa.execute-api.eu-west-2.amazonaws.com/dev2/bookings/client") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        
        let body: [String: Any] = [
            "locationId": parameter.table.locationId,
            "tableNumber": parameter.table.tableNumber,
            "date": parameter.date,
            "guestsNumber": parameter.guestsNumber,
            "timeFrom": parameter.timeFrom,
            "timeTo": parameter.timeTo
        ]
        
        request.httpBody = try JSONSerialization.data(withJSONObject: body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        print("DEBUG statusCode:", httpResponse.statusCode)
        print("DEBUG response body:", String(data: data, encoding: .utf8) ?? "nil")
        
        switch httpResponse.statusCode {
        case 200...299:
            let wrapper = try JSONDecoder().decode(CreateBookingResponse.self, from: data)
            let booking = wrapper.data
            return booking
        default:
            let errorResponse = try? JSONDecoder().decode(BookingErrorResponse.self, from: data)
            throw BookingError.serverMessage(errorResponse?.message ?? "Unknown server error")
        }
    }
    
    func cancelReservation(reservationId: String) async throws {
            guard let url = URL(string: "https://akt3upsgwa.execute-api.eu-west-2.amazonaws.com/dev2/reservations/\(reservationId)") else {
                throw URLError(.badURL)
            }
            
            var request = URLRequest(url: url)
            request.httpMethod = "DELETE"
            
            request.setValue("application/json", forHTTPHeaderField: "Accept")
            request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
            
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw URLError(.badServerResponse)
            }
            
            print("DEBUG: cancelReservation statusCode:", httpResponse.statusCode)
            print("DEBUG: cancelReservation response body:", String(data: data, encoding: .utf8) ?? "nil")
            
            guard 200...299 ~= httpResponse.statusCode else {
                throw URLError(.badServerResponse)
            }
        }
}
