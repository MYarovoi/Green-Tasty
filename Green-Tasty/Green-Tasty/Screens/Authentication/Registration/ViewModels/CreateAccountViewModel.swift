//
//  CreateAccountViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 11.03.2026.
//

import Foundation
import SwiftUI
import Observation

@MainActor
@Observable
final class CreateAccountViewModel {
    var firstName = ""
    var lastName = ""
    var email = ""
    var password = ""
    var confirmPassword = ""
    var securityText = ""
    var captchaText = ""

    var showValidation = false
    var isPasswordHidden = true
    var isConfirmPasswordHidden = true
    var isLoading = false
    var generalErrorMessage: String?
    var captchaErrorMessage: String?
    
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
        reloadCaptcha()
    }
        
    var firstNameError: String? {
        guard showValidation || !firstName.isEmpty else { return nil }
        return validator.validate(text: firstName, for: .firstName)?.errorDescription
    }
    
    var lastNameError: String? {
        guard showValidation || !lastName.isEmpty else { return nil }
        return validator.validate(text: lastName, for: .lastName)?.errorDescription
    }
    
    var emailError: String? {
        if let generalErrorMessage, !generalErrorMessage.isEmpty {
            return generalErrorMessage
        }
        
        guard showValidation || !email.isEmpty else { return nil }
        return validator.validate(text: email, for: .email)?.errorDescription
    }
    
    var confirmPasswordError: String? {
        guard showValidation || !confirmPassword.isEmpty else { return nil }
        return validator.validate(text: confirmPassword, for: .confirmPassword(password: password))?.errorDescription
    }
    
    var passwordRules: [PasswordRule] {
        validator.passwordRules(for: password)
    }
    
    var passwordErrorState: Bool {
        showValidation && !isPasswordValid
    }
    
    var isPasswordValid: Bool {
        validator.isPasswordValid(password)
    }
    
    var passwordStrengthText: String {
        validator.passwordStrengthText(for: password)
    }
    
    var confirmPasswordHintText: String {
        "Confirm password must match password"
    }
    
    var confirmPasswordHintColor: Color {
        if confirmPassword.isEmpty && !showValidation {
            return Color("NeutralNeutral 400")
        }
        
        return confirmPassword == password ? Color("Green200") : Color("Red400")
    }
    
    var securityTextError: String? {
        if let captchaErrorMessage, !captchaErrorMessage.isEmpty {
            return captchaErrorMessage
        }
        
        guard showValidation || !securityText.isEmpty else { return nil }
        
        if securityText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "Security text is required. Please enter the text from the picture."
        }
        
        return nil
    }
    
    var isFormValid: Bool {
        validator.validate(text: firstName, for: .firstName) == nil &&
        validator.validate(text: lastName, for: .lastName) == nil &&
        validator.validate(text: email, for: .email) == nil &&
        validator.validate(text: confirmPassword, for: .confirmPassword(password: password)) == nil &&
        validator.isPasswordValid(password) &&
        !securityText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    func createAccountTapped() {
        showValidation = true
        generalErrorMessage = nil
        captchaErrorMessage = nil
        
        guard isFormValid else { return }
        guard validateCaptcha() else { return }
        
        Task {
            await signUp()
        }
    }
    
    private func signUp() async {
        isLoading = true
        defer { isLoading = false }
        
        let request = SignUpRequest(
            firstName: firstName,
            lastName: lastName,
            email: email,
            password: password
        )
        
        do {
            _ = try await authManager.signUp(request: request)
            authCoordinator.push(
                .verificationCode(
                    context: VerificationContext(email: email)
                )
            )
        } catch let error as AuthError {
            generalErrorMessage = error.errorDescription
        } catch {
            generalErrorMessage = error.localizedDescription
        }
    }
    
    func clearEmailServerErrorIfNeeded() {
        if generalErrorMessage != nil {
            generalErrorMessage = nil
        }
    }
    
    func reloadCaptcha() {
        securityText = ""
        captchaErrorMessage = nil
        captchaText = Self.generateCaptcha()
    }

    func clearCaptchaErrorIfNeeded() {
        if captchaErrorMessage != nil {
            captchaErrorMessage = nil
        }
    }

    private func validateCaptcha() -> Bool {
        let normalizedInput = securityText.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !normalizedInput.isEmpty else {
            captchaErrorMessage = "Security text is required. Please enter the text from the picture."
            return false
        }
        
        guard normalizedInput == captchaText else {
            captchaErrorMessage = "CAPTCHA validation failed. Please ensure you've entered the correct characters and try again."
            return false
        }
        
        return true
    }

    private static func generateCaptcha(length: Int = 6) -> String {
        let characters = Array("ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789")
        return String((0..<length).compactMap { _ in characters.randomElement() })
    }
    
    func loginTapped() {
        authCoordinator.pop()
    }
}
