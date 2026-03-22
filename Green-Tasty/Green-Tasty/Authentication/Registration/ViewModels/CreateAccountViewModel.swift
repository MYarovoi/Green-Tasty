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

    var showValidation = false
    var isPasswordHidden = true
    var isConfirmPasswordHidden = true
    var isLoading = false
    var generalErrorMessage: String?
    
    private let authManager: AuthManagerProtocol
    private let validator: AuthValidationProviding
    private let coordinator: AppCoordinator
    
    init(
        authManager: AuthManagerProtocol,
        validator: AuthValidationProviding,
        coordinator: AppCoordinator
    ) {
        self.authManager = authManager
        self.validator = validator
        self.coordinator = coordinator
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
    
    var isFormValid: Bool {
        validator.validate(text: firstName, for: .firstName) == nil &&
        validator.validate(text: lastName, for: .lastName) == nil &&
        validator.validate(text: email, for: .email) == nil &&
        validator.validate(text: confirmPassword, for: .confirmPassword(password: password)) == nil &&
        validator.isPasswordValid(password)
    }
    
    func createAccountTapped() {
        showValidation = true
        generalErrorMessage = nil
        
        guard isFormValid else { return }
        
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
            password: password,
            confirmPassword: confirmPassword
        )
        
        do {
            _ = try await authManager.signUp(request: request)
            coordinator.setRoot(.login)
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
    
    func loginTapped() {
        coordinator.pop()
    }
}
