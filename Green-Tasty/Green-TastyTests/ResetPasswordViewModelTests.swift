//
//  ResetPasswordViewModelTests.swift
//  Green-TastyTests
//
//  Created by Sofiia Shalamai on 01.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct ResetPasswordViewModelTests {
    @Test("Reset password tapped with invalid fields shows validation")
    @MainActor
    func resetPasswordTappedWithInvalidFieldsShowsValidation() async throws {
        let viewModel = ResetPasswordViewModel(
            email: "test@mail.com",
            code: "123456",
            authManager: MockAuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.newPassword = "123"
        viewModel.confirmPassword = "456"

        viewModel.resetPasswordTapped()

        #expect(viewModel.showValidation == true)
        #expect(viewModel.isFormValid == false)
        #expect(viewModel.confirmPasswordError != nil)
    }
    
    @Test("Reset password with weak password shows password error state")
    @MainActor
    func resetPasswordWithWeakPasswordShowsPasswordErrorState() async throws {
        let viewModel = ResetPasswordViewModel(
            email: "test@mail.com",
            code: "123456",
            authManager: MockAuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.newPassword = "123"
        viewModel.confirmPassword = "123"

        viewModel.resetPasswordTapped()

        #expect(viewModel.showValidation == true)
        #expect(viewModel.passwordErrorState == true)
        #expect(viewModel.isFormValid == false)
    }

    @Test("Clear reset password server error")
    @MainActor
    func clearResetPasswordServerError() async throws {
        let viewModel = ResetPasswordViewModel(
            email: "test@mail.com",
            code: "123456",
            authManager: MockAuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.generalErrorMessage = "Server error"

        viewModel.clearServerErrorIfNeeded()

        #expect(viewModel.generalErrorMessage == nil)
    }
}
