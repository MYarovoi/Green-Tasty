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
    let secretCode: String
    
    var selectedTab: FeedbackTab = .service
    
    var visitorFeedback: VisitorFeedbackResponse?
    
    var serviceRating: Int = 0
    var serviceComment: String = ""
    
    var cuisineRating: Int = 0
    var cuisineComment: String = ""
    
    var isLoading: Bool = false
    var submitMessage: String?
    
    init(
        feedbackManager: FeedbackManagerProtocol,
        coordinator: AppCoordinator,
        reservationId: String,
        secretCode: String
    ) {
        self.feedbackManager = feedbackManager
        self.coordinator = coordinator
        self.reservationId = reservationId
        self.secretCode = secretCode
    }
    
    func onAppear() async {
        guard visitorFeedback == nil else { return }
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            let response = try await feedbackManager.getVisitorFeedback(
                reservationId: reservationId,
                secretCode: secretCode
            )
            visitorFeedback = response
        } catch {
            print("DEBUG: Failed to load visitor feedback info: \(error)")
        }
    }
    
    func updateRating(_ value: Int, for tab: FeedbackTab) {
        switch tab {
        case .service:
            serviceRating = value
        case .cuisine:
            cuisineRating = value
        }
    }
    
    func submitFeedback() async {
        let request = LeaveFeedbackRequest(
            reservationId: visitorFeedback?.reservationId ?? reservationId,
            serviceRating: serviceRating == 0 ? nil : String(serviceRating),
            serviceComment: serviceComment.nilIfBlank,
            cuisineRating: cuisineRating == 0 ? nil : String(cuisineRating),
            cuisineComment: cuisineComment.nilIfBlank
        )
        
        do {
            submitMessage = try await feedbackManager.submitFeedback(request)
            coordinator.dismissSheet()
        } catch {
            print("DEBUG: Failed to submit feedback: \(error)")
        }
    }
}

private extension String {
    var nilIfBlank: String? {
        trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? nil : self
    }
}

extension FeedbackViewModel {
    @MainActor
    static var preview: FeedbackViewModel {
        let viewModel = FeedbackViewModel(
            feedbackManager: MOCK_FeedbackManager(),
            coordinator: AppCoordinator(),
            reservationId: "672846d5c951184d705b65d7",
            secretCode: "preview_secret_code"
        )
        
        viewModel.visitorFeedback = VisitorFeedbackResponse(
            accessToken: "mock_access_token",
            reservationId: "672846d5c951184d705b65d7",
            serviceRating: "4.96",
            waiterImageName: "WaiterMock",
            waiterName: "Mario Jast"
        )
        viewModel.serviceRating = 4
        viewModel.cuisineRating = 4
        
        return viewModel
    }
}
