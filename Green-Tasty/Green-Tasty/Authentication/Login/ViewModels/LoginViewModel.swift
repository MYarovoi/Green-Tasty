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
    
    var onRegisterTapped: (() -> Void)?
    var onLoginSuccess: (() -> Void)?
    
    private let authManager: AuthManagerProtocol
    private let validator: AuthValidationProviding
    private let sessionManager: SessionManager
    
    init(
        authManager: AuthManagerProtocol,
        validator: AuthValidationProviding,
        sessionManager: SessionManager
    ) {
        self.authManager = authManager
        self.validator = validator
        self.sessionManager = sessionManager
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
    
    private func signIn() async {
        isLoading = true
        
        defer { isLoading = false }
        
        do {
            let request = SignInRequest(email: email, password: password)
            let response = try await authManager.signIn(request: request)
            
            sessionManager.startSession(accessToken: response.accessToken)
            onLoginSuccess?()
        } catch let error as AuthError {
            switch error {
            case .accountLocked:
                isAccountLocked = true
                generalErrorMessage = error.errorDescription
            case .invalidCredentials:
                generalErrorMessage = error.errorDescription
            case .emailAlreadyExists:
                generalErrorMessage = error.errorDescription
            }
        } catch {
            generalErrorMessage = error.localizedDescription
        }
    }
    
    func createAccountTapped() {
        onRegisterTapped?()
    }
    
    func clearServerErrorIfNeeded() {
        if generalErrorMessage != nil {
            generalErrorMessage = nil
            isAccountLocked = false
        }
    }
}
