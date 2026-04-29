//
//  FeedbacksResponse.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 25.03.2026.
//

import Foundation

struct FeedbacksResponse: Codable {
    let message: String
    let data: [Feedback]
    let errors: [String: String]?
}

struct Feedback: Codable, Identifiable {
    let id: String
    let rate: Int
    let comment: String
    let userName: String?
    let userAvatarUrl: String?
    let date: String?
    let type: String
    let locationId: String
}
