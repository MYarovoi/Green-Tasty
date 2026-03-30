//
//  FeedbackTab.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.03.2026.
//

import Foundation

enum FeedbackTab: String, CaseIterable, Hashable {
    case service
    case cuisine
    
    var title: String {
        switch self {
        case .service:
            return "Service"
        case .cuisine:
            return "Cuisine experience"
        }
    }
}
