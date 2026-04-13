//
//  ProfileViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 01.04.2026.
//

import SwiftUI
import Observation
import PhotosUI
import UniformTypeIdentifiers

@MainActor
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

    var profileErrorMessage: String?
    var passwordErrorMessage: String?
    var photoErrorMessage: String?

    var isSavingProfile = false
    var isChangingPassword = false
    var isUploadingPhoto = false
    var uploadedPhotoURL: String?
    var uploadedPhotoData: Data?
    
    private var hasLoadedProfile = false
    private let sessionManager: SessionManager
    
    private let validator: ProfileValidationProviding
    private let profileManager: ProfileManagerProtocol
    
    init(
        sessionManager: SessionManager,
        validator: ProfileValidationProviding,
        profileManager: ProfileManagerProtocol,
        firstName: String = "",
        lastName: String = ""
    ) {
        self.sessionManager = sessionManager
        self.validator = validator
        self.profileManager = profileManager
        self.firstName = firstName
        self.lastName = lastName
        self.savedFirstName = firstName
        self.savedLastName = lastName
        self.email = ""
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
        firstNameError != nil || lastNameError != nil || isSavingProfile
    }
    
    var isPasswordSaveDisabled: Bool {
        isChangingPassword
    }
    
    func handlePhotoSelection(_ item: PhotosPickerItem?) async {
        guard let item else {
            return
        }
        
        photoErrorMessage = nil
        profileErrorMessage = nil
        passwordErrorMessage = nil
        
        guard let data = try? await item.loadTransferable(type: Data.self),
              let contentType = resolvedContentType(from: item) else {
            photoErrorMessage = "Failed to load image. Please try another one."
            return
        }
        
        uploadedPhotoData = data
        
        await uploadPhoto(data: data, contentType: contentType)
    }
    
    func saveProfileTapped() {
        showProfileValidation = true
        showNoProfileChangesWarning = false
        profileErrorMessage = nil
        photoErrorMessage = nil
        
        guard firstNameError == nil,
              lastNameError == nil
        else {
            return
        }
        
        guard hasProfileChanges else {
            showNoProfileChangesWarning = true
            return
        }
        
        Task {
            await updateProfile()
        }
    }
    
    func profileFieldsDidChange() {
        showNoProfileChangesWarning = false
        profileErrorMessage = nil
        showsSuccessBanner = false
    }
    
    func savePasswordTapped() {
        showPasswordValidation = true
        passwordErrorMessage = nil
        profileErrorMessage = nil
        photoErrorMessage = nil
        showsSuccessBanner = false
        
        guard validator.validateOldPassword(oldPassword) == nil,
              validator.isPasswordValid(newPassword, oldPassword: oldPassword),
              validator.validateConfirmPassword(confirmNewPassword, password: newPassword) == nil
        else {
            return
        }
        
        Task {
            await changePassword()
        }
    }
    
    func loadProfileIfNeeded() async {
        guard !hasLoadedProfile else {
            return
        }
        
        hasLoadedProfile = true
        await loadProfile()
    }
    
    func dismissSuccessBanner() {
        showsSuccessBanner = false
    }
    
    func signOutTapped() async {
        await sessionManager.endSession()
    }
    
    private func loadProfile() async {
        guard let accessToken = sessionManager.token?.accessToken,
              !accessToken.isEmpty else {
            return
        }
        
        do {
            let profile = try await profileManager.fetchProfile(accessToken: accessToken)
            
            let resolvedFirstName = profile.firstName ?? ""
            let resolvedLastName = profile.lastName ?? ""
            let resolvedEmail = profile.email
            let resolvedPhotoURL = profile.photoUrl
            
            firstName = resolvedFirstName
            lastName = resolvedLastName
            savedFirstName = resolvedFirstName
            savedLastName = resolvedLastName
            
            if let resolvedEmail, !resolvedEmail.isEmpty {
                email = resolvedEmail
            }
            
            uploadedPhotoURL = resolvedPhotoURL
        } catch {
            print("LOAD PROFILE ERROR:", error.localizedDescription)
        }
    }

    private func updateProfile() async {
        guard let accessToken = sessionManager.token?.accessToken,
              !accessToken.isEmpty else {
            profileErrorMessage = ProfileError.unauthorized.errorDescription
            return
        }
        
        isSavingProfile = true
        defer { isSavingProfile = false }
        
        do {
            let request = UpdateProfileRequest(
                firstName: firstName,
                lastName: lastName
            )
            
            try await profileManager.updateProfile(
                request: request,
                accessToken: accessToken
            )
            
            await loadProfile()
            
            showsSuccessBanner = true
            successMessage = "Your Account has been updated successfully."
        } catch let error as ProfileError {
            profileErrorMessage = error.errorDescription
        } catch {
            profileErrorMessage = error.localizedDescription
        }
    }

    private func changePassword() async {
        guard let accessToken = sessionManager.token?.accessToken,
              !accessToken.isEmpty else {
            passwordErrorMessage = ProfileError.unauthorized.errorDescription
            return
        }
        
        isChangingPassword = true
        defer { isChangingPassword = false }
        
        do {
            let request = ChangePasswordRequest(
                oldPassword: oldPassword,
                newPassword: newPassword
            )
            
            try await profileManager.changePassword(
                request: request,
                accessToken: accessToken
            )
            
            oldPassword = ""
            newPassword = ""
            confirmNewPassword = ""
            showPasswordValidation = false
            
            showsSuccessBanner = true
            successMessage = "Your Account has been updated successfully."
        } catch let error as ProfileError {
            passwordErrorMessage = error.errorDescription
        } catch {
            passwordErrorMessage = error.localizedDescription
        }
    }

    private func uploadPhoto(data: Data, contentType: String) async {
        guard let accessToken = sessionManager.token?.accessToken,
              !accessToken.isEmpty else {
            photoErrorMessage = ProfileError.unauthorized.errorDescription
            return
        }
        
        isUploadingPhoto = true
        defer { isUploadingPhoto = false }
        
        do {
            let response = try await profileManager.uploadPhoto(
                data: data,
                contentType: contentType,
                accessToken: accessToken
            )
            
            let resolvedPhotoURL = response.photoUrl ?? uploadedPhotoURL
            uploadedPhotoURL = resolvedPhotoURL
            
            await loadProfile()
            
            showsSuccessBanner = true
            successMessage = response.message ?? "Your Account has been updated successfully."
        } catch let error as ProfileError {
            photoErrorMessage = error.errorDescription
        } catch {
            photoErrorMessage = error.localizedDescription
        }
    }
    
    private func resolvedContentType(from item: PhotosPickerItem) -> String? {
        if item.supportedContentTypes.contains(.png) {
            return "image/png"
        }
        
        if item.supportedContentTypes.contains(.jpeg) {
            return "image/jpeg"
        }
        
        return nil
    }
}
