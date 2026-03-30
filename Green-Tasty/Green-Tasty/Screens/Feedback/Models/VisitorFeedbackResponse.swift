//
//  VisitorFeedbackResponse.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.03.2026.
//

import Foundation

struct VisitorFeedbackResponse: Codable, Hashable {
    let accessToken: String
    let reservationId: String
    let serviceRating: String
    let waiterImageName: String
    let waiterName: String
}
