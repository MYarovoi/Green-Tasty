//
//  RegistrationValidator.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 11.03.2026.
//

import Foundation

final class RegistrationValidator: AuthValidationProviding {
    func validate(text: String, for field: ValidationFieldType) -> AuthValidationError? {
        switch field {
        case .firstName:
            return validateFirstName(text)
        case .lastName:
            return validateLastName(text)
        case .email:
            return validateEmail(text)
        case .confirmPassword(let password):
            return validateConfirmPassword(text, password: password)
        case .password:
            return nil
        }
    }
    
    func passwordRules(for password: String) -> [PasswordRule] {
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
}

// MARK: - Private helpers

private extension RegistrationValidator {
    func validateFirstName(_ value: String) -> AuthValidationError? {
        if value.isEmpty {
            return .emptyFirstName
        }
        if value.count > 50 || !isValidName(value) {
            return .invalidFirstName
        }
        return nil
    }
    
    func validateLastName(_ value: String) -> AuthValidationError? {
        if value.isEmpty {
            return .emptyLastName
        }
        if value.count > 50 || !isValidName(value) {
            return .invalidLastName
        }
        return nil
    }
    
    func validateEmail(_ value: String) -> AuthValidationError? {
        if value.isEmpty {
            return .emptyEmail
        }
        if value.count > 50 || !isValidEmail(value) {
            return .invalidEmail
        }
        return nil
    }
    
    func validateConfirmPassword(_ confirmPassword: String, password: String) -> AuthValidationError? {
        if confirmPassword.isEmpty {
            return .emptyConfirmPassword
        }
        if confirmPassword != password {
            return .passwordsDoNotMatch
        }
        return nil
    }
    
    func isValidName(_ value: String) -> Bool {
        let pattern = "^[A-Za-z'-]{1,50}$"
        return value.range(of: pattern, options: .regularExpression) != nil
    }
    
    func isValidEmail(_ value: String) -> Bool {
        let pattern = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        return value.range(of: pattern, options: .regularExpression) != nil
    }
    
    func containsUppercase(_ value: String) -> Bool {
        value.range(of: "[A-Z]", options: .regularExpression) != nil
    }
    
    func containsLowercase(_ value: String) -> Bool {
        value.range(of: "[a-z]", options: .regularExpression) != nil
    }
    
    func containsDigit(_ value: String) -> Bool {
        value.range(of: "[0-9]", options: .regularExpression) != nil
    }
    
    func containsSpecialCharacter(_ value: String) -> Bool {
        value.range(of: "[^A-Za-z0-9]", options: .regularExpression) != nil
    }
    
    func isValidPasswordLength(_ value: String) -> Bool {
        value.count >= 8 && value.count <= 16
    }
}
