//
//  FeedbackRequest.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.03.2026.
//

import Foundation

enum FeedbackType: String, Codable, Hashable {
    case service = "SERVICE"
    case cuisine = "CUISINE"
}

struct FeedbackRequest: Encodable, Hashable {
    let reservationId: String
    let reservationStatus: String
    let type: String
    let rating: Int
    let comment: String?
    let locationId: String?
}

struct FeedbackUpdateRequest: Encodable, Hashable {
    let reservationId: String
    let reservationStatus: String
    let rating: Int?
    let comment: String?
}
