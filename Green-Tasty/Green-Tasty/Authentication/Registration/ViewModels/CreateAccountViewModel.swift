//
//  CreateAccountViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 11.03.2026.
//

import Foundation
import SwiftUI
import Combine

final class CreateAccountViewModel: ObservableObject {
    @Published var firstName = ""
    @Published var lastName = ""
    @Published var email = ""
    @Published var password = ""
    @Published var confirmPassword = ""

    @Published var showValidation = false
    @Published var isPasswordHidden = true
    @Published var isConfirmPasswordHidden = true
    
    var onLoginTapped: (() -> Void)?
    var onRegistrationSuccess: (() -> Void)?
    
    var firstNameError: String? {
        guard showValidation || !firstName.isEmpty else { return nil }
        return RegistrationValidator.validateFirstName(firstName)
    }
    
    var lastNameError: String? {
        guard showValidation || !lastName.isEmpty else { return nil }
        return RegistrationValidator.validateLastName(lastName)
    }
    
    var emailError: String? {
        guard showValidation || !email.isEmpty else { return nil }
        return RegistrationValidator.validateEmail(email)
    }
    
    var confirmPasswordError: String? {
        guard showValidation || !confirmPassword.isEmpty else { return nil }
        return RegistrationValidator.validateConfirmPassword(confirmPassword, password: password)
    }
    
    var passwordRules: [PasswordRule] {
        RegistrationValidator.passwordRules(for: password)
    }
    
    var passwordErrorState: Bool {
        showValidation && !isPasswordValid
    }
    
    var isPasswordValid: Bool {
        RegistrationValidator.isPasswordValid(password)
    }
    
    var passwordStrengthText: String {
        RegistrationValidator.passwordStrengthText(for: password)
    }
    
    var confirmPasswordHintText: String {
        "Confirm password must match password"
    }
    
    var confirmPasswordHintColor: Color {
        if confirmPassword.isEmpty && !showValidation {
            return .gray
        }
        
        return confirmPassword == password ? .green : .red
    }
    
    var isFormValid: Bool {
        RegistrationValidator.validateFirstName(firstName) == nil &&
        RegistrationValidator.validateLastName(lastName) == nil &&
        RegistrationValidator.validateEmail(email) == nil &&
        RegistrationValidator.validateConfirmPassword(confirmPassword, password: password) == nil &&
        RegistrationValidator.isPasswordValid(password)
    }
    
    func createAccountTapped() {
        showValidation = true
        
        guard isFormValid else { return }
        
        onRegistrationSuccess?()
        
        // API request
        print("Create account request")
    }
    
    func loginTapped() {
        onLoginTapped?()
    }
}
