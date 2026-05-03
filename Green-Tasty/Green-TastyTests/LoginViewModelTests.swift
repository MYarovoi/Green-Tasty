//
//  LoginViewModelTests.swift
//  Green-TastyTests
//
//  Created by Sofiia Shalamai on 01.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct LoginViewModelTests {
    @Test("Registration success banner dismisses")
    @MainActor
    func dismissRegistrationSuccessBanner() async throws {
        let viewModel = LoginViewModel(
            authManager: MockAuthManager(),
            validator: LoginValidator(),
            sessionManager: SessionManager(
                tokenManager: AccessTokenManager(),
                userManager: UserManager()
            ),
            authCoordinator: AuthCoordinator(),
            showsRegistrationSuccessBanner: true
        )

        viewModel.dismissRegistrationSuccessBanner()

        #expect(viewModel.showsRegistrationSuccessBanner == false)
    }

    @Test("Password reset success banner dismisses")
    @MainActor
    func dismissPasswordResetSuccessBanner() async throws {
        let viewModel = LoginViewModel(
            authManager: MockAuthManager(),
            validator: LoginValidator(),
            sessionManager: SessionManager(
                tokenManager: AccessTokenManager(),
                userManager: UserManager()
            ),
            authCoordinator: AuthCoordinator(),
            showsPasswordResetSuccessBanner: true
        )

        viewModel.dismissPasswordResetSuccessBanner()

        #expect(viewModel.showsPasswordResetSuccessBanner == false)
    }

    @Test("Sign in tapped with empty fields shows validation")
    @MainActor
    func signInTappedWithEmptyFieldsShowsValidation() async throws {
        let viewModel = LoginViewModel(
            authManager: MockAuthManager(),
            validator: LoginValidator(),
            sessionManager: SessionManager(
                tokenManager: AccessTokenManager(),
                userManager: UserManager()
            ),
            authCoordinator: AuthCoordinator()
        )

        viewModel.signInTapped()

        #expect(viewModel.showValidation == true)
        #expect(viewModel.emailError != nil)
        #expect(viewModel.passwordError != nil)
    }

    @Test("Clear login server error")
    @MainActor
    func clearLoginServerError() async throws {
        let viewModel = LoginViewModel(
            authManager: MockAuthManager(),
            validator: LoginValidator(),
            sessionManager: SessionManager(
                tokenManager: AccessTokenManager(),
                userManager: UserManager()
            ),
            authCoordinator: AuthCoordinator()
        )

        viewModel.generalErrorMessage = "Server error"
        viewModel.isAccountLocked = true

        viewModel.clearServerErrorIfNeeded()

        #expect(viewModel.generalErrorMessage == nil)
        #expect(viewModel.isAccountLocked == false)
    }
}
