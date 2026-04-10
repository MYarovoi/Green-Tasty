//
//  ReservationsViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 06.04.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class ReservationsViewModel {
    let coordinator: AppCoordinator
    private let reservationsManager: ReservationsManagerProtocol
    
    var reservations: [ReservationItem] = []
    var isLoading: Bool = false
    var reservationToDelete: ReservationItem?
    var reservationToEdit: ReservationItem?
    
    init(
        coordinator: AppCoordinator,
        reservationsManager: ReservationsManagerProtocol
    ) {
        self.coordinator = coordinator
        self.reservationsManager = reservationsManager
    }
    
    func onAppear() async {
        guard reservations.isEmpty else { return }
        await fetchReservations()
    }
    
    func fetchReservations() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            reservations = try await reservationsManager.getReservations()
            sortReservations()
        } catch {
            print("DEBUG: Failed to load reservations: \(error)")
            reservations = []
        }
    }
    
    func leaveFeedbackTapped(for reservation: ReservationItem) {
        coordinator.presentSheet(
            .giveFeedback(
                reservationId: reservation.reservationId,
                secretCode: reservation.feedbackSecretCode ?? "preview_secret_code"
            )
        )
    }
    
    func editTapped(for reservation: ReservationItem)  {
        reservationToEdit = reservation
    }
    
    func saveEditedReservation(_ reservation: ReservationItem) async {
        do {
            _ = try await reservationsManager.editReservation(reservation)
            reservationToEdit = nil
            await fetchReservations()
        } catch {
            print("DEBUG: Failed to update reservation: \(error)")
        }
    }
    
    func deleteTapped(for reservation: ReservationItem)  {
        reservationToDelete = reservation
    }
    
    func confirmDeleteTapped(for reservation: ReservationItem) async {
        do {
            _ = try await reservationsManager.cancelReservation(id: reservation.reservationId)
            reservationToDelete = nil
            await fetchReservations()
        } catch {
            print("DEBUG: Failed to cancel reservation: \(error)")
        }
    }
    
    func dismissDeleteAlert() {
        reservationToDelete = nil
    }
    
    private func sortReservations() {
        reservations.sort { lhs, rhs in
            if lhs.reservationStatus == .canceled && rhs.reservationStatus != .canceled {
                return false
            }
            
            if lhs.reservationStatus != .canceled && rhs.reservationStatus == .canceled {
                return true
            }
            
            if lhs.date != rhs.date {
                return lhs.date < rhs.date
            }
            
            return lhs.timeFrom < rhs.timeFrom
        }
    }
}
