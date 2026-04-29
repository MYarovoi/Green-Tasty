//
//  FeedbackManager.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.03.2026.
//

import Foundation

protocol FeedbackManagerProtocol {
    func getFeedbacks(reservationId: String) async throws -> [ReservationFeedbackResponse]
    func createFeedback(_ request: FeedbackRequest) async throws -> ReservationFeedbackResponse
    func updateFeedback(feedbackId: String, request: FeedbackUpdateRequest) async throws -> ReservationFeedbackResponse
}

enum FeedbackRequestError: LocalizedError {
    case unauthorized
    case serverMessage(String)
    case invalidResponse
    
    var errorDescription: String? {
        switch self {
        case .unauthorized:
            return "Your session has expired. Please sign in again"
        case .serverMessage(let message):
            return message
        case .invalidResponse:
            return "Something went wrong. Please try again later"
        }
    }
}

final class MockFeedbackManager: FeedbackManagerProtocol {
    func getFeedbacks(reservationId: String) async throws -> [ReservationFeedbackResponse] {
        _ = reservationId
        return []
    }
    
    func createFeedback(_ request: FeedbackRequest) async throws -> ReservationFeedbackResponse {
        ReservationFeedbackResponse(
            id: UUID().uuidString,
            reservationId: request.reservationId,
            locationId: request.locationId,
            dishId: nil,
            type: request.type,
            rate: request.rating,
            comment: request.comment,
            date: ISO8601DateFormatter().string(from: Date())
        )
    }
    
    func updateFeedback(feedbackId: String, request: FeedbackUpdateRequest) async throws -> ReservationFeedbackResponse {
        ReservationFeedbackResponse(
            id: feedbackId,
            reservationId: request.reservationId,
            locationId: nil,
            dishId: nil,
            type: CommentSelection.service.rawValue,
            rate: request.rating ?? 0,
            comment: request.comment,
            date: ISO8601DateFormatter().string(from: Date())
        )
    }
}

final class LiveFeedbackManager: FeedbackManagerProtocol {
    private let baseURL = "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api"
    private let decoder = JSONDecoder()
    private let encoder = JSONEncoder()
    private let sessionManager: SessionManager
    
    init(sessionManager: SessionManager) {
        self.sessionManager = sessionManager
    }
    
    func getFeedbacks(reservationId: String) async throws -> [ReservationFeedbackResponse] {
        let (data, response) = try await authorizedRequest(
            path: "/feedbacks?reservationId=\(reservationId)",
            method: "GET"
        )
        
        let httpResponse = try validatedHTTPResponse(response)
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw mapError(data: data)
        }
        
        let wrapper = try decoder.decode(ReservationFeedbackListResponseWrapper.self, from: data)
        return wrapper.data
    }
    
    func createFeedback(_ request: FeedbackRequest) async throws -> ReservationFeedbackResponse {
        let body = try encoder.encode(request)
        print("DEBUG: create feedback request:", String(data: body, encoding: .utf8) ?? "nil")
        
        let (data, response) = try await authorizedRequest(
            path: "/feedbacks",
            method: "POST",
            body: body
        )
        
        if let httpResponse = response as? HTTPURLResponse {
            print("DEBUG: create feedback status:", httpResponse.statusCode)
        }
        print("DEBUG: create feedback response:", String(data: data, encoding: .utf8) ?? "nil")
        
        let httpResponse = try validatedHTTPResponse(response)
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw mapError(data: data)
        }
        
        let wrapper = try decoder.decode(ReservationFeedbackResponseWrapper.self, from: data)
        return wrapper.data
    }
    
    func updateFeedback(feedbackId: String, request: FeedbackUpdateRequest) async throws -> ReservationFeedbackResponse {
        let body = try encoder.encode(request)
        print("DEBUG: update feedback id:", feedbackId)
        print("DEBUG: update feedback request:", String(data: body, encoding: .utf8) ?? "nil")
        
        let (data, response) = try await authorizedRequest(
            path: "/feedbacks/\(feedbackId)",
            method: "PUT",
            body: body
        )
        
        if let httpResponse = response as? HTTPURLResponse {
            print("DEBUG: update feedback status:", httpResponse.statusCode)
        }
        print("DEBUG: update feedback response:", String(data: data, encoding: .utf8) ?? "nil")
        
        let httpResponse = try validatedHTTPResponse(response)
        guard (200...299).contains(httpResponse.statusCode) else {
            throw mapError(data: data)
        }
        
        let wrapper = try decoder.decode(ReservationFeedbackResponseWrapper.self, from: data)
        return wrapper.data
    }
}

private struct MessageOnlyApiResponseWrapper: Decodable {
    let message: String
    let data: EmptyData?
    let errors: [String: String]?
}

private struct EmptyData: Decodable {}

private extension LiveFeedbackManager {
    func authorizedRequest(
        path: String,
        method: String,
        body: Data? = nil
    ) async throws -> (Data, URLResponse) {
        guard let accessToken = sessionManager.token?.accessToken else {
            throw FeedbackRequestError.unauthorized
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
                throw FeedbackRequestError.unauthorized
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
            throw FeedbackRequestError.invalidResponse
        }
        
        return httpResponse
    }
    
    func mapError(data: Data) -> Error {
        if let errorResponse: MessageOnlyApiResponseWrapper = try? decoder.decode(
            MessageOnlyApiResponseWrapper.self,
            from: data
        ) {
            return FeedbackRequestError.serverMessage(errorResponse.message)
        }
        
        return FeedbackRequestError.invalidResponse
    }
}
