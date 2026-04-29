//
//  ReservationFeedbackResponse.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.03.2026.
//

import Foundation

struct ReservationFeedbackResponse: Codable, Hashable {
    let id: String
    let reservationId: String
    let locationId: String?
    let dishId: String?
    let type: String
    let rate: Int
    let comment: String?
    let date: String?
}

struct ReservationFeedbackListResponseWrapper: Decodable {
    let message: String
    let data: [ReservationFeedbackResponse]
    let errors: [String: String]?
}

struct ReservationFeedbackResponseWrapper: Decodable {
    let message: String
    let data: ReservationFeedbackResponse
    let errors: [String: String]?
}
