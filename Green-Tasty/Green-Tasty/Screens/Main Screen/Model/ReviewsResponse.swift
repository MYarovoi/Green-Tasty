//
//  ReviewsResponse.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 25.03.2026.
//

import Foundation

import Foundation

struct ReviewsResponse: Codable, Hashable {
    let message: String
    let averageRating: Double
    let totalReviews: Int
    let ratingBreakdown: [String: Int]
    let totalPages: Int
    let totalElements: Int
    let size: Int
    let content: [Review]
    let number: Int
    let sort: [SortInfo]
    let first: Bool
    let last: Bool
    let numberOfElements: Int
    let pageable: Pageable
    let empty: Bool
}

struct Review: Codable, Hashable, Identifiable {
    let id: String
    let rate: String
    let comment: String
    let userName: String
    let userAvatarUrl: String
    let date: String
    let type: ReviewType
    let locationId: String
}

enum ReviewType: String, Codable, Hashable {
    case serviceQuality = "SERVICE_QUALITY"
}

struct SortInfo: Codable, Hashable {
    let direction: String
    let nullHandling: String
    let ascending: Bool
    let property: String
    let ignoreCase: Bool
}

struct Pageable: Codable, Hashable {
    let offset: Int
    let sort: [SortInfo]
    let paged: Bool
    let pageSize: Int
    let pageNumber: Int
    let unpaged: Bool
}
