//
//  LoginViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class LoginViewModel {
    var email = ""
    var password = ""

    var showValidation = false
    var isPasswordHidden = true

    var generalErrorMessage: String?
    var isAccountLocked = false
    var isLoading = false
    var showsRegistrationSuccessBanner: Bool
    var showsPasswordResetSuccessBanner: Bool
    var showsEmailChangeSuccessBanner: Bool

    private let authManager: AuthManagerProtocol
    private let validator: AuthValidationProviding
    private let sessionManager: SessionManager
    private let authCoordinator: AuthCoordinator

    init(
        authManager: AuthManagerProtocol,
        validator: AuthValidationProviding,
        sessionManager: SessionManager,
        authCoordinator: AuthCoordinator,
        showsRegistrationSuccessBanner: Bool = false,
        showsPasswordResetSuccessBanner: Bool = false,
        showsEmailChangeSuccessBanner: Bool = false
    ) {
        self.authManager = authManager
        self.validator = validator
        self.sessionManager = sessionManager
        self.authCoordinator = authCoordinator
        self.showsRegistrationSuccessBanner = showsRegistrationSuccessBanner
        self.showsPasswordResetSuccessBanner = showsPasswordResetSuccessBanner
        self.showsEmailChangeSuccessBanner = showsEmailChangeSuccessBanner
    }

    func dismissRegistrationSuccessBanner() {
        showsRegistrationSuccessBanner = false
    }

    func dismissPasswordResetSuccessBanner() {
        showsPasswordResetSuccessBanner = false
    }

    func dismissEmailChangeSuccessBanner() {
        showsEmailChangeSuccessBanner = false
    }

    var emailError: String? {
        if let generalErrorMessage, !generalErrorMessage.isEmpty, !isAccountLocked {
            return generalErrorMessage
        }

        guard showValidation || !email.isEmpty else { return nil }
        return validator.validate(text: email, for: .email)?.errorDescription
    }

    var passwordError: String? {
        if let generalErrorMessage, !generalErrorMessage.isEmpty, !isAccountLocked {
            return generalErrorMessage
        }

        guard showValidation || !password.isEmpty else { return nil }
        return validator.validate(text: password, for: .password)?.errorDescription
    }

    var isFormValid: Bool {
        validator.validate(text: email, for: .email) == nil &&
            validator.validate(text: password, for: .password) == nil
    }

    func signInTapped() {
        showValidation = true
        generalErrorMessage = nil
        isAccountLocked = false

        guard isFormValid else { return }

        Task {
            await signIn()
        }
    }

    func present() {
        authCoordinator.dismiss()
    }

    private func signIn() async {
        isLoading = true

        defer { isLoading = false }

        do {
            let request = SignInRequest(email: email, password: password)
            let response = try await authManager.signIn(request: request)

            await sessionManager.startSession(
                accessToken: response.accessToken,
                refreshToken: response.refreshToken,
                isUserAuthorized: true
            )

            authCoordinator.dismiss()
        } catch let error as AuthError {
            switch error {
            case .accountLocked:
                isAccountLocked = true
                generalErrorMessage = error.errorDescription
            case .invalidCredentials:
                generalErrorMessage = error.errorDescription
            case .emailAlreadyExists:
                generalErrorMessage = error.errorDescription
            case .serverMessage:
                generalErrorMessage = error.errorDescription
            case .invalidResponse:
                generalErrorMessage = error.errorDescription
            case .fraudDetected:
                generalErrorMessage = error.errorDescription
            }
        } catch {
            generalErrorMessage = error.localizedDescription
        }
    }

    func createAccountTapped() {
        authCoordinator.push(.registration)
    }

    func forgotPasswordTapped() {
        authCoordinator.push(.forgotPassword)
    }

    func clearServerErrorIfNeeded() {
        if generalErrorMessage != nil {
            generalErrorMessage = nil
            isAccountLocked = false
        }
    }

    func authWithGoogle(idToken: String) async {
        do {
            let response = try await authManager.googleAuth(idToken: idToken)

            await sessionManager.startSession(
                accessToken: response.accessToken,
                refreshToken: response.refreshToken,
                isUserAuthorized: true
            )

            authCoordinator.dismiss()
        } catch {
            print("DEBUG: Error logging in with Google: \(error.localizedDescription)")
        }
    }
}
