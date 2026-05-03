//
//  ProfileViewModelTests.swift
//  Green-TastyTests
//
//  Created by Sofiia Shalamai on 01.05.2026.
//

import Testing
@testable import Green_Tasty
import Foundation

struct ProfileViewModelTests {
    @Test("Load profile fills profile fields")
    @MainActor
    func loadProfileFillsProfileFields() async throws {
        let sessionManager = SessionManager(
            tokenManager: AccessTokenManager(),
            userManager: UserManager()
        )

        await sessionManager.startSession(
            accessToken: "access-token",
            refreshToken: "refresh-token",
            isUserAuthorized: true
        )

        let viewModel = ProfileViewModel(
            sessionManager: sessionManager,
            validator: ProfileValidator(),
            profileManager: MockProfileManager()
        )

        await viewModel.loadProfileIfNeeded()

        #expect(viewModel.firstName == "Jonson")
        #expect(viewModel.lastName == "Doe")
        #expect(viewModel.email == "demo@example.com")
    }

    @Test("Save profile tapped without changes shows warning")
    @MainActor
    func saveProfileTappedWithoutChangesShowsWarning() async throws {
        let sessionManager = SessionManager(
            tokenManager: AccessTokenManager(),
            userManager: UserManager()
        )

        await sessionManager.startSession(
            accessToken: "access-token",
            refreshToken: "refresh-token",
            isUserAuthorized: true
        )

        let viewModel = ProfileViewModel(
            sessionManager: sessionManager,
            validator: ProfileValidator(),
            profileManager: MockProfileManager()
        )

        await viewModel.loadProfileIfNeeded()

        viewModel.saveProfileTapped()

        let warning = try #require(viewModel.profileChangeWarning)

        #expect(viewModel.showProfileValidation == true)
        #expect(viewModel.showNoProfileChangesWarning == true)
        #expect(warning == "No changes were made to your profile.")
    }

    @Test("Profile fields did change clears warning and errors")
    @MainActor
    func profileFieldsDidChangeClearsWarningAndErrors() async throws {
        let viewModel = ProfileViewModel(
            sessionManager: SessionManager(
                tokenManager: AccessTokenManager(),
                userManager: UserManager()
            ),
            validator: ProfileValidator(),
            profileManager: MockProfileManager()
        )

        viewModel.showNoProfileChangesWarning = true
        viewModel.profileErrorMessage = "Profile error"
        viewModel.showsSuccessBanner = true

        viewModel.profileFieldsDidChange()

        #expect(viewModel.showNoProfileChangesWarning == false)
        #expect(viewModel.profileErrorMessage == nil)
        #expect(viewModel.showsSuccessBanner == false)
    }

    @Test("Dismiss profile success banner")
    @MainActor
    func dismissProfileSuccessBanner() async throws {
        let viewModel = ProfileViewModel(
            sessionManager: SessionManager(
                tokenManager: AccessTokenManager(),
                userManager: UserManager()
            ),
            validator: ProfileValidator(),
            profileManager: MockProfileManager()
        )

        viewModel.showsSuccessBanner = true

        viewModel.dismissSuccessBanner()

        #expect(viewModel.showsSuccessBanner == false)
    }
    
    @Test("Sign out clears user session")
    @MainActor
    func signOutClearsUserSession() async throws {
        let sessionManager = SessionManager(
            tokenManager: AccessTokenManager(),
            userManager: UserManager()
        )

        await sessionManager.startSession(
            accessToken: "access-token",
            refreshToken: "refresh-token",
            isUserAuthorized: true
        )

        let viewModel = ProfileViewModel(
            sessionManager: sessionManager,
            validator: ProfileValidator(),
            profileManager: MockProfileManager()
        )

        await viewModel.signOutTapped()

        #expect(sessionManager.isUserAuthorized == false)
    }
    
    @Test("Save password tapped with invalid password shows validation")
    @MainActor
    func savePasswordTappedWithInvalidPasswordShowsValidation() async throws {
        let viewModel = ProfileViewModel(
            sessionManager: SessionManager(
                tokenManager: AccessTokenManager(),
                userManager: UserManager()
            ),
            validator: ProfileValidator(),
            profileManager: MockProfileManager()
        )

        viewModel.oldPassword = "OldPass1!"
        viewModel.newPassword = "123"
        viewModel.confirmNewPassword = "456"

        viewModel.savePasswordTapped()

        #expect(viewModel.showPasswordValidation == true)
        #expect(viewModel.showsSuccessBanner == false)
        #expect(viewModel.passwordErrorMessage == nil)
    }
}
