//
//  ProfileViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 01.04.2026.
//

import SwiftUI
import Observation

@Observable
final class ProfileViewModel {
    var firstName: String
    var lastName: String
    var email: String
    
    private var savedFirstName: String
    private var savedLastName: String
    
    var oldPassword = ""
    var newPassword = ""
    var confirmNewPassword = ""
    
    var isOldPasswordSecure = true
    var isNewPasswordSecure = true
    var isConfirmPasswordSecure = true
    
    var showProfileValidation = false
    var showNoProfileChangesWarning = false
    var showPasswordValidation = false
    var showsSuccessBanner = false
    var successMessage = "Your Account has been updated successfully."
    
    private let sessionManager: SessionManagerProtocol
    private let validator: ProfileValidationProviding
    
    init(
        sessionManager: SessionManagerProtocol,
        validator: ProfileValidationProviding,
        firstName: String = "",
        lastName: String = ""
    ) {
        self.sessionManager = sessionManager
        self.validator = validator
        self.firstName = firstName
        self.lastName = lastName
        self.savedFirstName = firstName
        self.savedLastName = lastName
        self.email = sessionManager.session?.user.email ?? ""
    }
    
    var fullName: String {
        "\(savedFirstName) \(savedLastName)".trimmingCharacters(in: .whitespaces)
    }
    
    var firstNameError: String? {
        guard showProfileValidation || !firstName.isEmpty else { return nil }
        return validator.validateName(firstName, fieldName: "First name")
    }
    
    var lastNameError: String? {
        guard showProfileValidation || !lastName.isEmpty else { return nil }
        return validator.validateName(lastName, fieldName: "Last name")
    }
    
    var newPasswordRules: [PasswordRule] {
        validator.passwordRules(for: newPassword, oldPassword: oldPassword)
    }
    
    var newPasswordStrengthText: String {
        validator.passwordStrengthText(for: newPassword, oldPassword: oldPassword)
    }
    
    var confirmPasswordHintText: String {
        "Confirm password must match new password"
    }
      
    var hasProfileChanges: Bool {
        firstName != savedFirstName || lastName != savedLastName
    }

    var profileChangeWarning: String? {
        guard showNoProfileChangesWarning else {
            return nil
        }
        
        return "No changes were made to your profile."
    }

    var isProfileSaveDisabled: Bool {
        firstNameError != nil || lastNameError != nil
    }
    
    func uploadPhotoTapped() {
        // UI only for now
    }
    
    func saveProfileTapped() {
        showProfileValidation = true
        showNoProfileChangesWarning = false
        
        guard firstNameError == nil,
              lastNameError == nil
        else {
            return
        }
        
        guard hasProfileChanges else {
            showNoProfileChangesWarning = true
            return
        }
        
        savedFirstName = firstName
        savedLastName = lastName
        
        showsSuccessBanner = true
        successMessage = "Your Account has been updated successfully."
    }
    
    func profileFieldsDidChange() {
        showNoProfileChangesWarning = false
    }
    
    func savePasswordTapped() {
        showPasswordValidation = true
        
        guard validator.validateOldPassword(oldPassword) == nil,
              validator.isPasswordValid(newPassword, oldPassword: oldPassword),
              validator.validateConfirmPassword(confirmNewPassword, password: newPassword) == nil
        else {
            return
        }
        
        oldPassword = ""
        newPassword = ""
        confirmNewPassword = ""
        
        showPasswordValidation = false
        showsSuccessBanner = true
        successMessage = "Your Account has been updated successfully."
    }
    
    func dismissSuccessBanner() {
        showsSuccessBanner = false
    }
    
    func signOutTapped() {
        sessionManager.endSession()
    }
}
