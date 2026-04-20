//
//  ReservationsManager.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 09.04.2026.
//

import Foundation

protocol ReservationsManagerProtocol {
    func getReservations() async throws -> [ReservationItem]
    func cancelReservation(id: String) async throws
    func editReservation(_ reservation: ReservationItem) async throws -> ReservationItem
}

enum ReservationRequestError: LocalizedError {
    case serverMessage(String)
    case invalidResponse
    
    var errorDescription: String? {
        switch self {
        case .serverMessage(let message):
            return message
        case .invalidResponse:
            return "Something went wrong. Please try again later"
        }
    }
}

final class MOCK_ReservationsManager: ReservationsManagerProtocol {
    private var mockReservations: [ReservationItem] = MOCK_ReservationsManager.loadMockReservations()
    
    func getReservations() async throws -> [ReservationItem] {
        mockReservations
    }
    
    func cancelReservation(id: String) async throws {
        guard let index = mockReservations.firstIndex(where: { $0.reservationId == id }) else {
            throw NSError(domain: "MOCK_ReservationsManager", code: 404)
        }
        
        let currentReservation = mockReservations[index]
        let canceledReservation = ReservationItem(
            reservationId: currentReservation.reservationId,
            locationId: currentReservation.locationId,
            tableNumber: currentReservation.tableNumber,
            date: currentReservation.date,
            timeFrom: currentReservation.timeFrom,
            timeTo: currentReservation.timeTo,
            guestsNumber: currentReservation.guestsNumber,
            status: ReservationStatus.canceled.rawValue,
            locationAddress: currentReservation.locationAddress,
            feedbackSecretCode: currentReservation.feedbackSecretCode,
            serviceFeedbackId: currentReservation.serviceFeedbackId,
            cuisineFeedbackId: currentReservation.cuisineFeedbackId
        )
        
        mockReservations[index] = canceledReservation
    }
    
    func editReservation(_ reservation: ReservationItem) async throws -> ReservationItem {
        guard reservation.guestsNumber > 0 else {
            throw NSError(domain: "MOCK_ReservationsManager", code: 400)
        }
        
        guard let index = mockReservations.firstIndex(where: { $0.reservationId == reservation.reservationId }) else {
            throw NSError(domain: "MOCK_ReservationsManager", code: 404)
        }
        
        mockReservations[index] = reservation
        return reservation
    }
}

final class LIVE_ReservationsManager: ReservationsManagerProtocol {
    private let sessionManager: SessionManager
    private let restaurantManager: RestaurantManagerProtocol
    private let decoder = JSONDecoder()
    private let encoder = JSONEncoder()
    private let baseURL = "https://jzg0mqc190.execute-api.eu-west-2.amazonaws.com/dev2"
    
    init(
        sessionManager: SessionManager,
        restaurantManager: RestaurantManagerProtocol
    ) {
        self.sessionManager = sessionManager
        self.restaurantManager = restaurantManager
    }
    
    func getReservations() async throws -> [ReservationItem] {
        let (data, response) = try await authorizedRequest(
            path: "/reservations",
            method: "GET"
        )
        
        let httpResponse = try validatedHTTPResponse(response)
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw try mapError(data: data)
        }
        print("DEBUG: reservations response body:", String(data: data, encoding: .utf8) ?? "nil")
        
        let reservationsResponse = try decoder.decode(ReservationsResponse.self, from: data)
        let locations = try? await restaurantManager.getListOfLocationsWithInfo()
        
        let locationAddresses = Dictionary(
            uniqueKeysWithValues: (locations ?? []).map { ($0.id, $0.address) }
        )
        
        return reservationsResponse.data.map {
            $0.withLocationAddress(locationAddresses[$0.locationId])
        }
    }
    
    func cancelReservation(id: String) async throws {
        let (data, response) = try await authorizedRequest(
            path: "/reservations/\(id)",
            method: "DELETE"
        )
        
        let httpResponse = try validatedHTTPResponse(response)
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw try mapError(data: data)
        }
        
        _ = try decoder.decode(CancelationResponse.self, from: data)
    }
    
    func editReservation(_ reservation: ReservationItem) async throws -> ReservationItem {
        let requestBody = UpdateReservationRequestDto(
            date: reservation.date,
            timeFrom: reservation.timeFrom,
            timeTo: reservation.timeTo,
            guestsNumber: reservation.guestsNumber,
            tableNumber: reservation.tableNumber
        )
        
        let bodyData = try encoder.encode(requestBody)
        
        let (data, response) = try await authorizedRequest(
            path: "/reservations/\(reservation.reservationId)",
            method: "PATCH",
            body: bodyData
        )
        
        let httpResponse = try validatedHTTPResponse(response)
        
        switch httpResponse.statusCode {
        case 200...299:
            if let updatedResponse = try? decoder.decode(ReservationApiResponseWrapper.self, from: data) {
                return updatedResponse.data.withLocationAddress(reservation.locationAddress)
            }
            
            if let suggestionResponse = try? decoder.decode(UpdateReservationSuggestionApiResponseWrapper.self, from: data) {
                throw ReservationRequestError.serverMessage(
                    suggestionResponse.data?.reason ?? suggestionResponse.message
                )
            }
            
            throw ReservationRequestError.invalidResponse
            
        case 409:
            if let suggestionResponse = try? decoder.decode(UpdateReservationSuggestionApiResponseWrapper.self, from: data) {
                throw ReservationRequestError.serverMessage(
                    suggestionResponse.data?.reason ?? suggestionResponse.message
                )
            }
            
            throw try mapError(data: data)
            
        default:
            throw try mapError(data: data)
        }
    }
}

private extension LIVE_ReservationsManager {
    func authorizedRequest(
        path: String,
        method: String,
        body: Data? = nil
    ) async throws -> (Data, URLResponse) {
        guard let accessToken = sessionManager.token?.accessToken else {
            throw SessionError.invalidToken
        }
        
        let firstAttempt = try await performRequest(
            token: accessToken,
            path: path,
            method: method,
            body: body
        )
        
        if let httpResponse = firstAttempt.1 as? HTTPURLResponse,
           httpResponse.statusCode == 401 {
            try await sessionManager.refreshToken()
            
            guard let newAccessToken = sessionManager.token?.accessToken else {
                throw SessionError.invalidToken
            }
            
            return try await performRequest(
                token: newAccessToken,
                path: path,
                method: method,
                body: body
            )
        }
        
        return firstAttempt
    }
    
    func performRequest(
        token: String,
        path: String,
        method: String,
        body: Data? = nil
    ) async throws -> (Data, URLResponse) {
        guard let url = URL(string: "\(baseURL)\(path)") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        if let body {
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = body
        }
        
        return try await URLSession.shared.data(for: request)
    }
    
    func validatedHTTPResponse(_ response: URLResponse) throws -> HTTPURLResponse {
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        return httpResponse
    }
    
    func mapError(data: Data) throws -> Error {
        if let errorResponse = try? decoder.decode(MessageOnlyApiResponseWrapper.self, from: data) {
            return ReservationRequestError.serverMessage(errorResponse.message)
        }
        
        return ReservationRequestError.invalidResponse
    }
}

private extension MOCK_ReservationsManager {
    static func loadMockReservations() -> [ReservationItem] {
        guard
            let url = Bundle.main.url(
                forResource: "reservations_mock",
                withExtension: "json"
            ),
            let data = try? Data(contentsOf: url),
            let response = try? JSONDecoder().decode(ReservationsResponse.self, from: data)
        else {
            return []
        }
        
        return response.data
    }
}

private extension ReservationItem {
    func withLocationAddress(_ address: String?) -> ReservationItem {
        ReservationItem(
            reservationId: reservationId,
            locationId: locationId,
            tableNumber: tableNumber,
            date: date,
            timeFrom: timeFrom,
            timeTo: timeTo,
            guestsNumber: guestsNumber,
            status: status,
            locationAddress: address ?? locationAddress,
            feedbackSecretCode: feedbackSecretCode,
            serviceFeedbackId: serviceFeedbackId,
            cuisineFeedbackId: cuisineFeedbackId
        )
    }
}

private struct ReservationApiResponseWrapper: Decodable {
    let message: String
    let data: ReservationItem
    let errors: [String: String]?
}

private struct MessageOnlyApiResponseWrapper: Decodable {
    let message: String
    let data: EmptyResponseData?
    let errors: [String: String]?
}

private struct UpdateReservationSuggestionApiResponseWrapper: Decodable {
    let message: String
    let data: UpdateReservationSuggestionData?
    let errors: [String: String]?
}

private struct UpdateReservationSuggestionData: Decodable {
    let reason: String?
}

private struct EmptyResponseData: Decodable {}

private struct UpdateReservationRequestDto: Encodable {
    let date: String
    let timeFrom: String
    let timeTo: String
    let guestsNumber: Int
    let tableNumber: Int
}
