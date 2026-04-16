//
//  ReservationsManager.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 09.04.2026.
//

import Foundation

protocol ReservationsManagerProtocol {
    func getReservations() async throws -> [ReservationItem]
    func cancelReservation(id: String) async throws -> ReservationItem
    func editReservation(_ reservation: ReservationItem) async throws -> ReservationItem
}

final class MOCK_ReservationsManager: ReservationsManagerProtocol {
    private var mockReservations: [ReservationItem] = MOCK_ReservationsManager.loadMockReservations()
    
    func getReservations() async throws -> [ReservationItem] {
        mockReservations
    }
    
    func cancelReservation(id: String) async throws -> ReservationItem {
        guard let index = mockReservations.firstIndex(where: { $0.reservationId == id }) else {
            throw NSError(domain: "MOCK_ReservationsManager", code: 404)
        }
        
        let currentReservation = mockReservations[index]
        let canceledReservation = ReservationItem(
            reservationId: currentReservation.reservationId,
            locationId: currentReservation.locationId,
            tableNumber: currentReservation.tableNumber,
            date: currentReservation.date,
            timeFrom: currentReservation.timeFrom,
            timeTo: currentReservation.timeTo,
            guestsNumber: currentReservation.guestsNumber,
            status: ReservationStatus.canceled.rawValue,
            locationAddress: currentReservation.locationAddress,
            feedbackSecretCode: currentReservation.feedbackSecretCode,
            serviceFeedbackId: currentReservation.serviceFeedbackId,
            cuisineFeedbackId: currentReservation.cuisineFeedbackId
        )
        
        mockReservations[index] = canceledReservation
        return canceledReservation
    }
    
    func editReservation(_ reservation: ReservationItem) async throws -> ReservationItem {
        guard reservation.guestsNumber > 0 else {
            throw NSError(domain: "MOCK_ReservationsManager", code: 400)
        }
        
        guard let index = mockReservations.firstIndex(where: { $0.reservationId == reservation.reservationId }) else {
            throw NSError(domain: "MOCK_ReservationsManager", code: 404)
        }
        
        mockReservations[index] = reservation
        return reservation
    }
}

private extension MOCK_ReservationsManager {
    static func loadMockReservations() -> [ReservationItem] {
        guard
            let url = Bundle.main.url(
                forResource: "reservations_mock",
                withExtension: "json"
            ),
            let data = try? Data(contentsOf: url),
            let response = try? JSONDecoder().decode(ReservationsResponse.self, from: data)
        else {
            return []
        }
        
        return response.data
    }
}
