//
//  FeedbackViewModelTests.swift
//  Green-TastyTests
//
//  Created by Sofiia Shalamai on 01.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct FeedbackViewModelTests {
    @Test("Update service rating")
    @MainActor
    func updateServiceRating() async throws {
        let viewModel = FeedbackViewModel(
            feedbackManager: MockFeedbackManager(),
            coordinator: AppCoordinator(),
            reservationId: "reservation-1",
            reservationStatus: ReservationStatus.finished.rawValue,
            locationId: "location-1",
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        )

        viewModel.updateRating(4, for: .service)

        #expect(viewModel.serviceRating == 4)
    }

    @Test("Update cuisine rating")
    @MainActor
    func updateCuisineRating() async throws {
        let viewModel = FeedbackViewModel(
            feedbackManager: MockFeedbackManager(),
            coordinator: AppCoordinator(),
            reservationId: "reservation-1",
            reservationStatus: ReservationStatus.finished.rawValue,
            locationId: "location-1",
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        )

        viewModel.updateRating(5, for: .cuisine)

        #expect(viewModel.cuisineRating == 5)
    }

    @Test("Submit feedback without rating shows validation message")
    @MainActor
    func submitFeedbackWithoutRatingShowsValidationMessage() async throws {
        let viewModel = FeedbackViewModel(
            feedbackManager: MockFeedbackManager(),
            coordinator: AppCoordinator(),
            reservationId: "reservation-1",
            reservationStatus: ReservationStatus.finished.rawValue,
            locationId: "location-1",
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        )

        await viewModel.submitFeedback()

        #expect(viewModel.submitMessage == "Please rate at least one category")
    }

    @Test("Submit service feedback creates feedback id")
    @MainActor
    func submitServiceFeedbackCreatesFeedbackId() async throws {
        let viewModel = FeedbackViewModel(
            feedbackManager: MockFeedbackManager(),
            coordinator: AppCoordinator(),
            reservationId: "reservation-1",
            reservationStatus: ReservationStatus.finished.rawValue,
            locationId: "location-1",
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        )

        viewModel.serviceRating = 5
        viewModel.serviceComment = "Good service"

        await viewModel.submitFeedback()

        #expect(viewModel.serviceFeedbackId != nil)
    }

    @Test("Submit cuisine feedback creates feedback id")
    @MainActor
    func submitCuisineFeedbackCreatesFeedbackId() async throws {
        let viewModel = FeedbackViewModel(
            feedbackManager: MockFeedbackManager(),
            coordinator: AppCoordinator(),
            reservationId: "reservation-1",
            reservationStatus: ReservationStatus.finished.rawValue,
            locationId: "location-1",
            serviceFeedbackId: nil,
            cuisineFeedbackId: nil
        )

        viewModel.cuisineRating = 5
        viewModel.cuisineComment = "Good food"

        await viewModel.submitFeedback()

        #expect(viewModel.cuisineFeedbackId != nil)
    }
    
    @Test("Submit button title is update when feedback already exists")
    @MainActor
    func submitButtonTitleIsUpdateWhenFeedbackAlreadyExists() async throws {
        let viewModel = FeedbackViewModel(
            feedbackManager: MockFeedbackManager(),
            coordinator: AppCoordinator(),
            reservationId: "reservation-1",
            reservationStatus: ReservationStatus.finished.rawValue,
            locationId: "location-1",
            serviceFeedbackId: "service-feedback-1",
            cuisineFeedbackId: nil
        )

        #expect(viewModel.submitButtonTitle == "Update Feedback")
    }
    
    @Test("Submit service feedback keeps existing feedback id")
    @MainActor
    func submitServiceFeedbackKeepsExistingFeedbackId() async throws {
        let viewModel = FeedbackViewModel(
            feedbackManager: MockFeedbackManager(),
            coordinator: AppCoordinator(),
            reservationId: "reservation-1",
            reservationStatus: ReservationStatus.finished.rawValue,
            locationId: "location-1",
            serviceFeedbackId: "existing-service-feedback-id",
            cuisineFeedbackId: nil
        )

        viewModel.serviceRating = 5
        viewModel.serviceComment = "Updated service"

        await viewModel.submitFeedback()

        #expect(viewModel.serviceFeedbackId == "existing-service-feedback-id")
    }
}
