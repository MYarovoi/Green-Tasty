//
//  ForgotPasswordViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.04.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class ForgotPasswordViewModel {
    var email = ""
    var showValidation = false
    var isLoading = false
    var generalErrorMessage: String?
    
    private let authManager: AuthManagerProtocol
    private let validator: AuthValidationProviding
    private let authCoordinator: AuthCoordinator
    
    init(
        authManager: AuthManagerProtocol,
        validator: AuthValidationProviding,
        authCoordinator: AuthCoordinator
    ) {
        self.authManager = authManager
        self.validator = validator
        self.authCoordinator = authCoordinator
    }
    
    var emailError: String? {
        if let generalErrorMessage, !generalErrorMessage.isEmpty {
            return generalErrorMessage
        }
        
        guard showValidation || !email.isEmpty else { return nil }
        return validator.validate(text: email, for: .email)?.errorDescription
    }
    
    var isFormValid: Bool {
        validator.validate(text: email, for: .email) == nil
    }
    
    func sendResetCodeTapped() {
        showValidation = true
        generalErrorMessage = nil
        
        guard isFormValid else { return }
        
        Task {
            await requestPasswordReset()
        }
    }
    
    func createAccountTapped() {
        authCoordinator.push(.registration)
    }
    
    func clearServerErrorIfNeeded() {
        if generalErrorMessage != nil {
            generalErrorMessage = nil
        }
    }
    
    private func requestPasswordReset() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let request = ForgotPasswordRequest(
                email: email.trimmingCharacters(in: .whitespacesAndNewlines)
            )
            
            try await authManager.forgotPassword(request: request)
            authCoordinator.push(
                .passwordResetEmailSent(
                    email: email.trimmingCharacters(in: .whitespacesAndNewlines)
                )
            )
        } catch let error as AuthError {
            generalErrorMessage = error.errorDescription
        } catch {
            generalErrorMessage = error.localizedDescription
        }
    }
}
