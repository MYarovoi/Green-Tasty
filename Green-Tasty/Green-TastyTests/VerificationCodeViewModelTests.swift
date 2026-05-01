//
//  VerificationCodeViewModelTests.swift
//  Green-TastyTests
//
//  Created by Sofiia Shalamai on 01.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct VerificationCodeViewModelTests {
    @Test("Verification code error appears for empty code")
    @MainActor
    func verificationCodeErrorForEmptyCode() async throws {
        let viewModel = VerificationCodeViewModel(
            context: VerificationContext(email: "test@mail.com"),
            authManager: MockAuthManager(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.continueTapped()

        #expect(viewModel.showValidation == true)
        #expect(viewModel.codeError != nil)
    }
    
    @Test("Continue tapped with expired code shows error")
    @MainActor
    func continueTappedWithExpiredCodeShowsError() async throws {
        let viewModel = VerificationCodeViewModel(
            context: VerificationContext(email: "test@mail.com"),
            authManager: MockAuthManager(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.code = "123456"
        viewModel.isCodeExpired = true

        viewModel.continueTapped()

        #expect(viewModel.generalErrorMessage == "The verification code has expired.")
    }

    @Test("Clear verification code error")
    @MainActor
    func clearVerificationCodeError() async throws {
        let viewModel = VerificationCodeViewModel(
            context: VerificationContext(email: "test@mail.com"),
            authManager: MockAuthManager(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.generalErrorMessage = "Code error"

        viewModel.clearErrorIfNeeded()

        #expect(viewModel.generalErrorMessage == nil)
    }
}
