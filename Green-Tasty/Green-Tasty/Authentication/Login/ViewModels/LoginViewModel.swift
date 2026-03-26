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
    private let sessionManager: SessionManagerProtocol
    private let coordinator: AppCoordinator
    
    init(
        authManager: AuthManagerProtocol,
        validator: AuthValidationProviding,
        sessionManager: SessionManagerProtocol,
        coordinator: AppCoordinator,
        showsRegistrationSuccessBanner: Bool = false
    ) {
        self.authManager = authManager
        self.validator = validator
        self.sessionManager = sessionManager
        self.coordinator = coordinator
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
            
            let tokenForUserInfo = response.idToken ?? response.accessToken
            let payload = JWTDecoder.decodePayload(tokenForUserInfo)
            
            let groups = payload?["cognito:groups"] as? [String]
            let email = payload?["email"] as? String
            let id = payload?["sub"] as? String
            
            let role: UserRole?
            if let groups, groups.contains(UserRole.customer.rawValue) {
                role = .customer
            } else {
                role = nil
            }
            
            let user = AuthorizedUser(
                id: id,
                email: email,
                role: role
            )
            
            sessionManager.startSession(
                accessToken: response.accessToken,
                idToken: response.idToken,
                user: user
            )
            print("LOGIN ROLE:", user.role?.rawValue ?? "nil")
            
            coordinator.setRoot(.mainTabs)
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
        coordinator.push(.registration)
    }
    
    func clearServerErrorIfNeeded() {
        if generalErrorMessage != nil {
            generalErrorMessage = nil
            isAccountLocked = false
        }
    }
}
