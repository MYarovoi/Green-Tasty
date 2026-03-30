//
//  FeedbackManager.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.03.2026.
//

import Foundation

protocol FeedbackManagerProtocol {
    func getVisitorFeedback(reservationId: String, secretCode: String) async throws -> VisitorFeedbackResponse
    func submitFeedback(_ request: LeaveFeedbackRequest) async throws -> String
}

final class MOCK_FeedbackManager: FeedbackManagerProtocol {
    func getVisitorFeedback(reservationId: String, secretCode: String) async throws -> VisitorFeedbackResponse {
        guard let url = Bundle.main.url(forResource: "visitor_feedback", withExtension: "json") else {
            throw URLError(.fileDoesNotExist)
        }
        
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(VisitorFeedbackResponse.self, from: data)
    }
    
    func submitFeedback(_ request: LeaveFeedbackRequest) async throws -> String {
        return "Feedback has been created"
    }
}
