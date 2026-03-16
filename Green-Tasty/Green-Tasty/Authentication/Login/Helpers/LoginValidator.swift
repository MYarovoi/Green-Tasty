//
//  LoginValidator.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import Foundation

final class LoginValidator: AuthValidationProviding {
    func validate(text: String, for field: ValidationFieldType) -> AuthValidationError? {
        switch field {
        case .email:
            return validateEmail(text)
        case .password:
            return validatePassword(text)
        default:
            return nil
        }
    }
}

// MARK: - Private helpers

private extension LoginValidator {
    func validateEmail(_ value: String) -> AuthValidationError? {
        if value.isEmpty {
            return .emptyEmail
        }
        
        let pattern = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let isValid = value.range(of: pattern, options: .regularExpression) != nil
        
        if !isValid {
            return .invalidEmail
        }
        
        return nil
    }
    
    func validatePassword(_ value: String) -> AuthValidationError? {
        if value.isEmpty {
            return .emptyPassword
        }
        
        return nil
    }
}
