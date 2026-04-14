//
//  ReservationStatus.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 09.04.2026.
//

import Foundation

enum ReservationStatus: String, Codable {
    case reserved = "RESERVED"
    case inProgress = "IN_PROGRESS"
    case finished = "FINISHED"
    case canceled = "CANCELED"
    
    var badgeTitle: String {
        switch self {
        case .reserved:
            return "Reserved"
        case .inProgress:
            return "In Progress"
        case .finished:
            return "Finished"
        case .canceled:
            return "Canceled"
        }
    }
}
