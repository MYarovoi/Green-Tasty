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
    let errors: [String: String]?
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

    var displayStatus: ReservationStatus {
        switch reservationStatus {
        case .canceled:
            return .canceled
        case .finished:
            return .finished
        case .inProgress:
            return .inProgress
        case .reserved:
            guard let startDate = reservationStartDate, let endDate = reservationEndDate else {
                return .reserved
            }

            let now = Date()

            if now >= endDate {
                return .finished
            }

            if now >= startDate && now < endDate {
                return .inProgress
            }

            return .reserved
        }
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
        displayStatus == .reserved
    }

    var shouldShowEditButton: Bool {
        displayStatus == .reserved
    }

    var shouldShowLeaveFeedbackButton: Bool {
        reservationStatus == .inProgress || reservationStatus == .finished
    }

    var feedbackButtonTitle: String {
        switch reservationStatus {
        case .finished:
            return hasAnyFeedback ? "Update Feedback" : "Leave Feedback"
        case .inProgress:
            return hasAnyFeedback ? "Update Feedback" : "Leave Feedback"
        case .reserved, .canceled:
            return ""
        }
    }

    var isUpcoming: Bool {
        guard let startDate = reservationStartDate else {
            return false
        }
        return startDate >= Date()
    }

    private var hasAnyFeedback: Bool {
        serviceFeedbackId != nil || cuisineFeedbackId != nil
    }
}

private extension ReservationItem {
    var reservationStartDate: Date? {
        Self.reservationDateFormatter.date(from: "\(date) \(timeFrom)")
    }

    var reservationEndDate: Date? {
        Self.reservationDateFormatter.date(from: "\(date) \(timeTo)")
    }

    static let reservationDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()
}

extension ReservationItem {
    func withFeedbackIds(
        serviceFeedbackId: String?,
        cuisineFeedbackId: String?
    ) -> ReservationItem {
        ReservationItem(
            reservationId: reservationId,
            locationId: locationId,
            tableNumber: tableNumber,
            date: date,
            timeFrom: timeFrom,
            timeTo: timeTo,
            guestsNumber: guestsNumber,
            status: status,
            locationAddress: locationAddress,
            feedbackSecretCode: feedbackSecretCode,
            serviceFeedbackId: serviceFeedbackId,
            cuisineFeedbackId: cuisineFeedbackId
        )
    }
}
