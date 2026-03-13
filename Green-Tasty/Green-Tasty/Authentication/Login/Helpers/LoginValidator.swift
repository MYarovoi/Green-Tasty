//
//  LoginValidator.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import Foundation

enum LoginValidator {
    static func validateEmail(_ value: String) -> String? {
        if value.isEmpty {
            return "Email address is required. Please enter your email to continue."
        }
        
        let pattern = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let isValid = value.range(of: pattern, options: .regularExpression) != nil
        
        if !isValid {
            return "Please enter a valid email address"
        }
        
        return nil
    }
    
    static func validatePassword(_ value: String) -> String? {
        if value.isEmpty {
            return "Password is required. Please enter your password to continue."
        }
        
        return nil
    }
}
