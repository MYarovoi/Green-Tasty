//
//  ForgotPasswordViewModelTests.swift
//  Green-TastyTests
//
//  Created by Sofiia Shalamai on 01.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct ForgotPasswordViewModelTests {
    @Test("Send reset code tapped with invalid email shows validation")
    @MainActor
    func sendResetCodeTappedWithInvalidEmailShowsValidation() async throws {
        let viewModel = ForgotPasswordViewModel(
            authManager: MockAuthManager(),
            validator: LoginValidator(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.email = "wrong-email"

        viewModel.sendResetCodeTapped()

        #expect(viewModel.showValidation == true)
        #expect(viewModel.emailError != nil)
    }

    @Test("Clear forgot password server error")
    @MainActor
    func clearForgotPasswordServerError() async throws {
        let viewModel = ForgotPasswordViewModel(
            authManager: MockAuthManager(),
            validator: LoginValidator(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.generalErrorMessage = "Server error"

        viewModel.clearServerErrorIfNeeded()

        #expect(viewModel.generalErrorMessage == nil)
    }
}
