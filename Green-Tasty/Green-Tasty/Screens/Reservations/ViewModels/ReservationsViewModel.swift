//
//  ReservationsViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 06.04.2026.
//

import Foundation

@MainActor
@Observable
final class ReservationsViewModel {
    let coordinator: AppCoordinator
    let restaurantManager: RestaurantManagerProtocol
    private let reservationsManager: ReservationsManagerProtocol
    private let feedbackManager: FeedbackManagerProtocol
    
    var reservations: [ReservationItem] = []
    var isLoading: Bool = false
    var reservationToDelete: ReservationItem?
    var reservationToEdit: ReservationItem?
    
    init(
        coordinator: AppCoordinator,
        reservationsManager: ReservationsManagerProtocol,
        restaurantManager: RestaurantManagerProtocol,
        feedbackManager: FeedbackManagerProtocol
    ) {
        self.coordinator = coordinator
        self.reservationsManager = reservationsManager
        self.restaurantManager = restaurantManager
        self.feedbackManager = feedbackManager
    }
    
    func onAppear() async {
        await fetchReservations()
    }
    
    func fetchReservations() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let loadedReservations = try await reservationsManager.getReservations()
            reservations = try await enrichReservationsWithFeedbackIds(loadedReservations)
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
                reservationStatus: reservation.displayStatus.rawValue,
                locationId: reservation.locationId,
                serviceFeedbackId: reservation.serviceFeedbackId,
                cuisineFeedbackId: reservation.cuisineFeedbackId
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
            try await reservationsManager.cancelReservation(id: reservation.reservationId)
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
            let lhsPriority = statusPriority(for: lhs.displayStatus)
            let rhsPriority = statusPriority(for: rhs.displayStatus)
            
            if lhsPriority != rhsPriority {
                return lhsPriority < rhsPriority
            }
            
            if lhs.date != rhs.date {
                return lhs.date < rhs.date
            }
            
            return lhs.timeFrom < rhs.timeFrom
        }
    }
    
    private func statusPriority(for status: ReservationStatus) -> Int {
        switch status {
        case .reserved, .inProgress:
            return 0
        case .finished:
            return 1
        case .canceled:
            return 2
        }
    }
    
    private func enrichReservationsWithFeedbackIds(_ reservations: [ReservationItem]) async throws -> [ReservationItem] {
        var updatedReservations: [ReservationItem] = []
        updatedReservations.reserveCapacity(reservations.count)
        
        for reservation in reservations {
            guard reservation.displayStatus == .inProgress || reservation.displayStatus == .finished else {
                updatedReservations.append(reservation)
                continue
            }
            
            do {
                let feedbacks = try await feedbackManager.getFeedbacks(reservationId: reservation.reservationId)
                
                let serviceFeedbackId = feedbacks.first(where: { $0.type == FeedbackType.service.rawValue })?.id
                let cuisineFeedbackId = feedbacks.first(where: { $0.type == FeedbackType.cuisine.rawValue })?.id
                
                updatedReservations.append(
                    reservation.withFeedbackIds(
                        serviceFeedbackId: serviceFeedbackId,
                        cuisineFeedbackId: cuisineFeedbackId
                    )
                )
            } catch {
                print("DEBUG: Failed to load feedbacks for reservation \(reservation.reservationId): \(error)")
                updatedReservations.append(reservation)
            }
        }
        
        return updatedReservations
    }
}
