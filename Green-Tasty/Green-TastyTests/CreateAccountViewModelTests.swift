//
//  CreateAccountViewModelTests.swift
//  Green-TastyTests
//
//  Created by Sofiia Shalamai on 01.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct CreateAccountViewModelTests {
    @Test("Create account tapped with empty fields shows validation")
    @MainActor
    func createAccountTappedWithEmptyFieldsShowsValidation() async throws {
        let viewModel = CreateAccountViewModel(
            authManager: MockAuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.createAccountTapped()

        #expect(viewModel.showValidation == true)
        #expect(viewModel.firstNameError != nil)
        #expect(viewModel.lastNameError != nil)
        #expect(viewModel.emailError != nil)
        #expect(viewModel.securityTextError != nil)
    }

    @Test("Reload captcha clears security text and captcha error")
    @MainActor
    func reloadCaptchaClearsSecurityTextAndError() async throws {
        let viewModel = CreateAccountViewModel(
            authManager: MockAuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.securityText = "wrong"
        viewModel.captchaErrorMessage = "Captcha error"

        viewModel.reloadCaptcha()

        #expect(viewModel.securityText.isEmpty)
        #expect(viewModel.captchaErrorMessage == nil)
        #expect(viewModel.captchaText.isEmpty == false)
    }
    
    @Test("Create account tapped with wrong captcha shows captcha error")
    @MainActor
    func createAccountTappedWithWrongCaptchaShowsCaptchaError() async throws {
        let viewModel = CreateAccountViewModel(
            authManager: MockAuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.firstName = "John"
        viewModel.lastName = "Doe"
        viewModel.email = "john.doe@mail.com"
        viewModel.password = "Password1!"
        viewModel.confirmPassword = "Password1!"
        viewModel.securityText = "wrong"

        viewModel.createAccountTapped()

        #expect(viewModel.showValidation == true)
        #expect(viewModel.captchaErrorMessage == "CAPTCHA validation failed. Please ensure you've entered the correct characters and try again.")
    }

    @Test("Clear email server error")
    @MainActor
    func clearEmailServerError() async throws {
        let viewModel = CreateAccountViewModel(
            authManager: MockAuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.generalErrorMessage = "Email already exists"

        viewModel.clearEmailServerErrorIfNeeded()

        #expect(viewModel.generalErrorMessage == nil)
    }

    @Test("Clear captcha error")
    @MainActor
    func clearCaptchaError() async throws {
        let viewModel = CreateAccountViewModel(
            authManager: MockAuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: AuthCoordinator()
        )

        viewModel.captchaErrorMessage = "Captcha error"

        viewModel.clearCaptchaErrorIfNeeded()

        #expect(viewModel.captchaErrorMessage == nil)
    }
}
