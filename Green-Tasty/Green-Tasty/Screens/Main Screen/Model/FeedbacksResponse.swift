//
//  FeedbacksResponse.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 25.03.2026.
//

import Foundation

struct FeedbacksResponse: Codable {
    let message: String
    let data: FeedbacksData
    let errors: String?
}

struct FeedbacksData: Codable {
    let content: [Feedback]
    let totalElements: Int
    let totalPages: Int
    let page: Int
    let size: Int
    let averageRating: Double
    let ratingBreakdown: [String: Int]
}

struct Feedback: Codable, Identifiable {
    let id: String
    let rate: Int
    let comment: String
    let userName: String?
    let userAvatarUrl: String?
    let date: String
    let type: String
    let locationId: String
}
