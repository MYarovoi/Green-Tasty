//
//  FeedbackViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 30.03.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class FeedbackViewModel {
    private let feedbackManager: FeedbackManagerProtocol
    let coordinator: AppCoordinator
    
    let reservationId: String
    let reservationStatus: String
    let locationId: String?
    var serviceFeedbackId: String?
    var cuisineFeedbackId: String?
    
    var selectedTab: CommentSelection = .service
    
    var serviceRating: Int = 0
    var serviceComment: String = ""
    
    var cuisineRating: Int = 0
    var cuisineComment: String = ""
    
    var isLoading: Bool = false
    var submitMessage: String?
    var errorMessage: String?

    var submitButtonTitle: String {
        hasExistingFeedback ? "Update Feedback" : "Submit Feedback"
    }

    private var hasExistingFeedback: Bool {
        serviceFeedbackId != nil || cuisineFeedbackId != nil
    }
    
    init(
        feedbackManager: FeedbackManagerProtocol,
        coordinator: AppCoordinator,
        reservationId: String,
        reservationStatus: String,
        locationId: String?,
        serviceFeedbackId: String?,
        cuisineFeedbackId: String?
    ) {
        self.feedbackManager = feedbackManager
        self.coordinator = coordinator
        self.reservationId = reservationId
        self.reservationStatus = reservationStatus
        self.locationId = locationId
        self.serviceFeedbackId = serviceFeedbackId
        self.cuisineFeedbackId = cuisineFeedbackId
    }
    
    func onAppear() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let feedbacks = try await feedbackManager.getFeedbacks(reservationId: reservationId)
            
            
            if let serviceFeedback = feedbacks.first(where: { $0.type == FeedbackType.service.rawValue }) {
                serviceFeedbackId = serviceFeedback.id
                serviceRating = serviceFeedback.rate
                serviceComment = serviceFeedback.comment ?? ""
            }

            if let cuisineFeedback = feedbacks.first(where: { $0.type == FeedbackType.cuisine.rawValue }) {
                cuisineFeedbackId = cuisineFeedback.id
                cuisineRating = cuisineFeedback.rate
                cuisineComment = cuisineFeedback.comment ?? ""
            }
            
        } catch {
            errorMessage = "Failed to load feedbacks."
            print("DEBUG: Failed to load feedbacks: \(error)")
        }
    }
    
    func updateRating(_ value: Int, for tab: CommentSelection) {
        switch tab {
        case .service:
            serviceRating = value
        case .cuisine:
            cuisineRating = value
        }
    }
    
    func submitFeedback() async {
        guard serviceRating > 0 || cuisineRating > 0 else {
            submitMessage = "Please rate at least one category"
            return
        }
        do {
            if serviceRating > 0 {
                if let serviceFeedbackId {
                    let request = FeedbackUpdateRequest(
                        reservationId: reservationId,
                        reservationStatus: reservationStatus,
                        rating: serviceRating,
                        comment: serviceComment.nilIfBlank
                    )
                    
                    _ = try await feedbackManager.updateFeedback(
                        feedbackId: serviceFeedbackId,
                        request: request
                    )
                } else {
                    let request = FeedbackRequest(
                        reservationId: reservationId,
                        reservationStatus: reservationStatus,
                        type: FeedbackType.service.rawValue,
                        rating: serviceRating,
                        comment: serviceComment.nilIfBlank,
                        locationId: nil
                    )
                    
                    let createdFeedback = try await feedbackManager.createFeedback(request)
                    serviceFeedbackId = createdFeedback.id
                }
            }
            
            if cuisineRating > 0 {
                if let cuisineFeedbackId {
                    let request = FeedbackUpdateRequest(
                        reservationId: reservationId,
                        reservationStatus: reservationStatus,
                        rating: cuisineRating,
                        comment: cuisineComment.nilIfBlank
                    )
                    
                    _ = try await feedbackManager.updateFeedback(
                        feedbackId: cuisineFeedbackId,
                        request: request
                    )
                } else {
                    let request = FeedbackRequest(
                        reservationId: reservationId,
                        reservationStatus: reservationStatus,
                        type: FeedbackType.cuisine.rawValue,
                        rating: cuisineRating,
                        comment: cuisineComment.nilIfBlank,
                        locationId: locationId
                    )
                    
                    let createdFeedback = try await feedbackManager.createFeedback(request)
                    cuisineFeedbackId = createdFeedback.id
                }
            }
            
            coordinator.dismissSheet()
        } catch {
            errorMessage = error.localizedDescription
            print("DEBUG: Failed to submit feedback: \(error)")
        }
    }
}

private extension String {
    var nilIfBlank: String? {
        trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? nil : self
    }
}
