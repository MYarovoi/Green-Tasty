//
//  LeaveFeedbackRequest.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.03.2026.
//

import Foundation

struct LeaveFeedbackRequest: Encodable, Hashable {
    let reservationId: String
    let serviceRating: String?
    let serviceComment: String?
    let cuisineRating: String?
    let cuisineComment: String?
}
