//
//  ResetPasswordViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.04.2026.
//

import Foundation
import Observation

enum ConfirmPasswordHintState {
    case neutral
    case valid
    case invalid
}

@MainActor
@Observable
final class ResetPasswordViewModel {
    let email: String
    let code: String
    
    var newPassword = ""
    var confirmPassword = ""
    
    var showValidation = false
    var isPasswordHidden = true
    var isConfirmPasswordHidden = true
    var isLoading = false
    var generalErrorMessage: String?
    
    private let authManager: AuthManagerProtocol
    private let validator: AuthValidationProviding
    private let authCoordinator: AuthCoordinator
    
    init(
        email: String,
        code: String,
        authManager: AuthManagerProtocol,
        validator: AuthValidationProviding,
        authCoordinator: AuthCoordinator
    ) {
        self.email = email
        self.code = code
        self.authManager = authManager
        self.validator = validator
        self.authCoordinator = authCoordinator
    }
    
    var passwordRules: [PasswordRule] {
        validator.passwordRules(for: newPassword)
    }
    
    var passwordStrengthText: String {
        validator.passwordStrengthText(for: newPassword)
    }
    
    var passwordErrorState: Bool {
        showValidation && !isPasswordValid
    }
    
    var isPasswordValid: Bool {
        validator.isPasswordValid(newPassword)
    }
    
    var confirmPasswordError: String? {
        guard showValidation || !confirmPassword.isEmpty else { return nil }
        return validator.validate(
            text: confirmPassword,
            for: .confirmPassword(password: newPassword)
        )?.errorDescription
    }
    
    var confirmPasswordHintText: String {
        "Confirm password must match new password"
    }
    
    var confirmPasswordHintState: ConfirmPasswordHintState {
        if confirmPassword.isEmpty && !showValidation {
            return .neutral
        }

        return confirmPassword == newPassword ? .valid : .invalid
    }
    
    var isFormValid: Bool {
        validator.isPasswordValid(newPassword) &&
        validator.validate(
            text: confirmPassword,
            for: .confirmPassword(password: newPassword)
        ) == nil
    }
    
    func resetPasswordTapped() {
        showValidation = true
        generalErrorMessage = nil
        
        guard isFormValid else { return }
        
        Task {
            await resetPassword()
        }
    }
    
    func clearServerErrorIfNeeded() {
        if generalErrorMessage != nil {
            generalErrorMessage = nil
        }
    }
    
    private func resetPassword() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let request = ResetPasswordRequest(
                email: email,
                code: code,
                newPassword: newPassword
            )
            
            try await authManager.resetPassword(request: request)
            
            authCoordinator.setRoot(
                .login(showPasswordResetSuccess: true)
            )
        } catch let error as AuthError {
            generalErrorMessage = error.errorDescription
        } catch {
            generalErrorMessage = error.localizedDescription
        }
    }
}
