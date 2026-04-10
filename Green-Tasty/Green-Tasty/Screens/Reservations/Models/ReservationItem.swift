//
//  ReservationItem.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 09.04.2026.
//

import Foundation

struct ReservationsResponse: Codable {
    let message: String
    let data: [ReservationItem]
    let errors: String?
}

struct ReservationItem: Codable, Hashable, Identifiable {
    let reservationId: String
    let locationId: String
    let tableNumber: Int
    let date: String
    let timeFrom: String
    let timeTo: String
    let guestsNumber: Int
    let status: String
    
    let locationAddress: String?
    let feedbackSecretCode: String?
    let serviceFeedbackId: String?
    let cuisineFeedbackId: String?
    
    var id: String {
        reservationId
    }
    
    var reservationStatus: ReservationStatus {
        ReservationStatus(rawValue: status) ?? .reserved
    }
    
    var formattedDate: String {
        date.toReservationDisplayDate() ?? date
    }
    
    var formattedTime: String {
        "\(timeFrom.toReservationDisplayTime()) - \(timeTo.toReservationDisplayTime())"
    }
    
    var guestsText: String {
        "\(guestsNumber) Guests"
    }
    
    var tableText: String {
        "Table #\(tableNumber)"
    }
    
    var canBeDeleted: Bool {
        reservationStatus == .reserved
    }
    
    var shouldShowEditButton: Bool {
        reservationStatus == .reserved
    }
    
    var shouldShowLeaveFeedbackButton: Bool {
        reservationStatus == .inProgress || reservationStatus == .finished
    }
    
    var feedbackButtonTitle: String {
        switch reservationStatus {
        case .finished:
            return hasAnyFeedback ? "Update Feedback" : "Leave Feedback"
        case .inProgress:
            return "Leave Feedback"
        case .reserved, .canceled:
            return ""
        }
    }
    
    private var hasAnyFeedback: Bool {
        serviceFeedbackId != nil || cuisineFeedbackId != nil
    }
}

