//
//  ProfileValidator.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 01.04.2026.
//

import Foundation

protocol ProfileValidationProviding {
    func validateName(_ value: String, fieldName: String) -> String?
    func validateEmail(_ value: String) -> String?
    func validateOldPassword(_ value: String) -> String?
    func validateConfirmPassword(_ value: String, password: String) -> String?
    func passwordRules(for password: String, oldPassword: String) -> [PasswordRule]
    func isPasswordValid(_ password: String, oldPassword: String) -> Bool
    func passwordStrengthText(for password: String, oldPassword: String) -> String
}

extension ProfileValidationProviding {
    func isPasswordValid(_ password: String, oldPassword: String) -> Bool {
        passwordRules(for: password, oldPassword: oldPassword).allSatisfy(\.isValid)
    }

    func passwordStrengthText(for password: String, oldPassword: String) -> String {
        let score = passwordRules(for: password, oldPassword: oldPassword)
            .filter(\.isValid)
            .count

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

final class ProfileValidator: ProfileValidationProviding {
    func validateName(_ value: String, fieldName: String) -> String? {
        if value.isEmpty {
            return "\(fieldName) is required. Please enter your \(fieldName.lowercased()) to continue."
        }

        let pattern = "^[A-Za-z'-]{1,50}$"
        let isValid = value.range(of: pattern, options: .regularExpression) != nil

        if !isValid {
            return "\(fieldName) must be up to 50 characters. Only Latin letters, hyphens, and apostrophes are allowed."
        }

        return nil
    }
    
    func validateEmail(_ value: String) -> String? {
        let trimmedValue = value.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if trimmedValue.isEmpty {
            return "Email address is required. Please enter your email to continue."
        }
        
        let pattern = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let isValid = trimmedValue.range(of: pattern, options: .regularExpression) != nil
        
        if !isValid || trimmedValue.count > 50 {
            return "Invalid email address. Please ensure it follows the format: username@domain.com"
        }
        
        return nil
    }

    func validateOldPassword(_ value: String) -> String? {
        if value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "Old password is required."
        }

        return nil
    }

    func validateConfirmPassword(_ value: String, password: String) -> String? {
        if value.isEmpty {
            return "Confirm password is required."
        }

        if value != password {
            return "Confirm password must match new password."
        }

        return nil
    }

    func passwordRules(for password: String, oldPassword: String) -> [PasswordRule] {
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
            ),
            PasswordRule(
                title: "New password should not match old password",
                isValid: !password.isEmpty && password != oldPassword
            )
        ]
    }

    func isPasswordValid(_ password: String, oldPassword: String) -> Bool {
        passwordRules(for: password, oldPassword: oldPassword).allSatisfy(\.isValid)
    }

    func passwordStrengthText(for password: String, oldPassword: String) -> String {
        let score = passwordRules(for: password, oldPassword: oldPassword)
            .filter(\.isValid)
            .count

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

private extension ProfileValidator {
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
