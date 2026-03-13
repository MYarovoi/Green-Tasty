//
//  RegistrationValidator.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 11.03.2026.
//

import Foundation

enum RegistrationValidator {
    
    static func validateFirstName(_ value: String) -> String? {
        if value.isEmpty {
            return "First name is required. Please enter your first name to continue"
        }
        if value.count > 50 || !isValidName(value) {
            return "First name must be up to 50 characters. Only Latin letters, hyphens, apostrophes are allowed."
        }
        return nil
    }
    
    static func validateLastName(_ value: String) -> String? {
        if value.isEmpty {
            return "Last name is required. Please enter your last name to continue"
        }
        if value.count > 50 || !isValidName(value) {
            return "Last name must be up to 50 characters. Only Latin letters, hyphens, apostrophes are allowed."
        }
        return nil
    }
    
    static func validateEmail(_ value: String) -> String? {
        if value.isEmpty {
            return "Email address is required. Please enter your email to continue"
        }
        if value.count > 50 || !isValidEmail(value) {
            return "Invalid email address. Please ensure it follows the format: username@domain.com"
        }
        return nil
    }
    
    static func validateConfirmPassword(_ confirmPassword: String, password: String) -> String? {
        if confirmPassword.isEmpty {
            return "Confirm password is required"
        }
        if confirmPassword != password {
            return "Confirm password must match password."
        }
        return nil
    }
    
    static func passwordRules(for password: String) -> [PasswordRule] {
        [
            PasswordRule(
                title: "At least one uppercase letter required",
                isValid: containsUppercase(password)
            ),
            PasswordRule(
                title: "At least one lowercase letter required",
                isValid: containsLowercase(password)
            ),
            PasswordRule(
                title: "At least one number required",
                isValid: containsDigit(password)
            ),
            PasswordRule(
                title: "At least one special character required",
                isValid: containsSpecialCharacter(password)
            ),
            PasswordRule(
                title: "Password must be 8-16 characters long",
                isValid: isValidPasswordLength(password)
            )
        ]
    }
    
    static func isPasswordValid(_ password: String) -> Bool {
        passwordRules(for: password).allSatisfy(\.isValid)
    }
    
    static func passwordStrengthText(for password: String) -> String {
        let score = passwordRules(for: password).filter(\.isValid).count
        
        switch score {
        case 0...2:
            return "Weak"
        case 3...4:
            return "Medium"
        default:
            return "Strong"
        }
    }
}

// MARK: - Private Helpers

private extension RegistrationValidator {
    
    static func isValidName(_ value: String) -> Bool {
        let pattern = "^[A-Za-z'-]{1,50}$"
        return value.range(of: pattern, options: .regularExpression) != nil
    }
    
    static func isValidEmail(_ value: String) -> Bool {
        let pattern = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        return value.range(of: pattern, options: .regularExpression) != nil
    }
    
    static func containsUppercase(_ value: String) -> Bool {
        value.range(of: "[A-Z]", options: .regularExpression) != nil
    }
    
    static func containsLowercase(_ value: String) -> Bool {
        value.range(of: "[a-z]", options: .regularExpression) != nil
    }
    
    static func containsDigit(_ value: String) -> Bool {
        value.range(of: "[0-9]", options: .regularExpression) != nil
    }
    
    static func containsSpecialCharacter(_ value: String) -> Bool {
        value.range(of: "[^A-Za-z0-9]", options: .regularExpression) != nil
    }
    
    static func isValidPasswordLength(_ value: String) -> Bool {
        value.count >= 8 && value.count <= 16
    }
}
