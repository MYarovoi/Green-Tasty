//
//  ReservationsViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 06.04.2026.
//

import Foundation
import Observation

@Observable
final class ReservationsViewModel {
    let coordinator: AppCoordinator
    
    init(coordinator: AppCoordinator) {
        self.coordinator = coordinator
    }
    
    func leaveFeedbackTapped() {
        coordinator.presentSheet(
            .giveFeedback(
                reservationId: "672846d5c951184d705b65d7",
                secretCode: "preview_secret_code"
            )
        )
    }
}
