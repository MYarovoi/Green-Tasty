//
//  LoginViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import Foundation
import Combine

final class LoginViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    
    @Published var showValidation = false
    @Published var isPasswordHidden = true
    
    @Published var generalErrorMessage: String?
    @Published var isAccountLocked = false
    
    var onRegisterTapped: (() -> Void)?
    var onLoginSuccess: (() -> Void)?
    
    var emailError: String? {
        if let generalErrorMessage, !generalErrorMessage.isEmpty, !isAccountLocked {
            return "Incorect email or password. Try again or create an account."
        }
        
        guard showValidation || !email.isEmpty else { return nil }
        return LoginValidator.validateEmail(email)
    }
    
    var passwordError: String? {
        if let generalErrorMessage, !generalErrorMessage.isEmpty, !isAccountLocked {
            return "Incorect email or password. Try again or create an account."
        }
        
        guard showValidation || !password.isEmpty else { return nil }
        return LoginValidator.validatePassword(password)
    }
    
    var isFormValid: Bool {
        LoginValidator.validateEmail(email) == nil &&
        LoginValidator.validatePassword(password) == nil
    }
    
    func signInTapped() {
        showValidation = true
        generalErrorMessage = nil
        isAccountLocked = false
        
        guard isFormValid else { return }
        
        // create ARI request
        // demo logic for now
        
        if email == "locked@demo.com" {
            isAccountLocked = true
            generalErrorMessage = "Your account is temporarily locked due to multiple failed login attempts. Please try again later."
        }
        
        if email == "wrong@demo.com" || password == "wrong" {
            generalErrorMessage = "Incorect email or password. Try again or create an account."
            return
        }
        
        onLoginSuccess?()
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
