//
//  ReservationItem+Mock.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 09.04.2026.
//

import Foundation

extension ReservationItem {
    static let mocks: [ReservationItem] = [
        ReservationItem(
            reservationId: "reservation_1",
            locationId: "loc-1",
            tableNumber: 1,
            date: "2026-03-10",
            timeFrom: "12:15",
            timeTo: "13:45",
            guestsNumber: 4,
            status: "RESERVED",
            locationAddress: "48 Rustaveli Avenue",
            feedbackSecretCode: "preview_secret_code",
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        ),
        ReservationItem(
            reservationId: "reservation_2",
            locationId: "loc-1",
            tableNumber: 1,
            date: "2026-03-14",
            timeFrom: "12:15",
            timeTo: "13:45",
            guestsNumber: 4,
            status: "IN_PROGRESS",
            locationAddress: "48 Rustaveli Avenue",
            feedbackSecretCode: "preview_secret_code",
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        ),
        ReservationItem(
            reservationId: "reservation_3",
            locationId: "loc-1",
            tableNumber: 1,
            date: "2026-06-06",
            timeFrom: "12:15",
            timeTo: "13:45",
            guestsNumber: 4,
            status: "FINISHED",
            locationAddress: "48 Rustaveli Avenue",
            feedbackSecretCode: "preview_secret_code",
            serviceFeedbackId: "service_feedback_1",
            cuisineFeedbackId: nil
        ),
        ReservationItem(
            reservationId: "reservation_4",
            locationId: "loc-1",
            tableNumber: 1,
            date: "2026-03-28",
            timeFrom: "12:15",
            timeTo: "13:45",
            guestsNumber: 4,
            status: "CANCELED",
            locationAddress: "48 Rustaveli Avenue",
            feedbackSecretCode: nil,
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        ),
    ]
}
