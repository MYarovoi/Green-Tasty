//
//  AuthValidation.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 16.03.2026.
//

import Foundation

enum ValidationFieldType {
    case email
    case password
    case firstName
    case lastName
    case confirmPassword(password: String)
}

enum AuthValidationError: LocalizedError, Equatable {
    case emptyEmail
    case invalidEmail
    case emptyPassword
    
    case emptyFirstName
    case invalidFirstName
    case emptyLastName
    case invalidLastName
    
    case emptyConfirmPassword
    case passwordsDoNotMatch
    
    var errorDescription: String? {
        switch self {
        case .emptyEmail:
            return "Email address is required. Please enter your email to continue."
        case .invalidEmail:
            return "Invalid email address. Please ensure it follows the format: username@domain.com"
        case .emptyPassword:
            return "Password is required. Please enter your password to continue."
            
        case .emptyFirstName:
            return "First name is required. Please enter your first name to continue."
        case .invalidFirstName:
            return "First name must be up to 50 characters. Only Latin letters, hyphens, and apostrophes are allowed."
            
        case .emptyLastName:
            return "Last name is required. Please enter your last name to continue."
        case .invalidLastName:
            return "Last name must be up to 50 characters. Only Latin letters, hyphens, and apostrophes are allowed."
            
        case .emptyConfirmPassword:
            return "Confirm password is required."
        case .passwordsDoNotMatch:
            return "Confirm password must match password."
        }
    }
}

protocol AuthValidationProviding {
    func validate(text: String, for field: ValidationFieldType) -> AuthValidationError?
    func passwordRules(for password: String) -> [PasswordRule]
    func isPasswordValid(_ password: String) -> Bool
    func passwordStrengthText(for password: String) -> String
}

extension AuthValidationProviding {
    func passwordRules(for password: String) -> [PasswordRule] { [] }
    
    func isPasswordValid(_ password: String) -> Bool {
        passwordRules(for: password).allSatisfy(\.isValid)
    }
    
    func passwordStrengthText(for password: String) -> String {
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
