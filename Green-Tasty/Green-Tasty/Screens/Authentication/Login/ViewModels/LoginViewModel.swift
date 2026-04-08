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
        
    private let authManager: AuthManagerProtocol
    private let validator: AuthValidationProviding
    private let sessionManager: SessionManager
    private let authCoordinator: AuthCoordinator
    
    init(
        authManager: AuthManagerProtocol,
        validator: AuthValidationProviding,
        sessionManager: SessionManager,
        authCoordinator: AuthCoordinator,
        showsRegistrationSuccessBanner: Bool = false
    ) {
        self.authManager = authManager
        self.validator = validator
        self.sessionManager = sessionManager
        self.authCoordinator = authCoordinator
        self.showsRegistrationSuccessBanner = showsRegistrationSuccessBanner
    }
    
    func dismissRegistrationSuccessBanner() {
        showsRegistrationSuccessBanner = false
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
            
            let role = UserRole.customer
            
            let user = AuthorizedUser(
                email: request.email,
                role: role
            )
            
            await sessionManager.startSession(accessToken: response.accessToken, refreshToken: response.refreshToken, user: user)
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
            }
        } catch {
            generalErrorMessage = error.localizedDescription
        }
    }
    
    func createAccountTapped() {
        authCoordinator.push(.registration)
    }
    
    func clearServerErrorIfNeeded() {
        if generalErrorMessage != nil {
            generalErrorMessage = nil
            isAccountLocked = false
        }
    }
}
