//
//  CreateAccountViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 11.03.2026.
//

import SwiftUI
import RecaptchaEnterprise

@MainActor
@Observable
final class CreateAccountViewModel {
    var firstName = ""
    var lastName = ""
    var email = ""
    var password = ""
    var confirmPassword = ""
    
    var showValidation = false
    var isPasswordHidden = true
    var isConfirmPasswordHidden = true
    var isLoading = false
    var generalErrorMessage: String?
    
    private let authManager: AuthManagerProtocol
    private let validator: AuthValidationProviding
    private let authCoordinator: AuthCoordinator
    private var recaptchaClient: RecaptchaClient?
    private static let recaptchaKey = "recaptchaKey"
    
    init(
        authManager: AuthManagerProtocol,
        validator: AuthValidationProviding,
        authCoordinator: AuthCoordinator,
    ) {
        self.authManager = authManager
        self.validator = validator
        self.authCoordinator = authCoordinator
        
        Task {
            do {
                guard let siteKey = KeychainManager.shared.get(forKey: Self.recaptchaKey, service: AccessTokenManager.service) else { return }
                self.recaptchaClient = try await Recaptcha.fetchClient(withSiteKey: siteKey)
            } catch let error as RecaptchaError {
                print("RecaptchaClient creation error: \(String(describing: error.errorMessage)).")
            } catch {
                print("Error getting reCAPTCHA site key: \(error)")
            }
        }
    }
    
    var firstNameError: String? {
        guard showValidation || !firstName.isEmpty else { return nil }
        return validator.validate(text: firstName, for: .firstName)?.errorDescription
    }
    
    var lastNameError: String? {
        guard showValidation || !lastName.isEmpty else { return nil }
        return validator.validate(text: lastName, for: .lastName)?.errorDescription
    }
    
    var emailError: String? {
        if let generalErrorMessage, !generalErrorMessage.isEmpty {
            return generalErrorMessage
        }
        
        guard showValidation || !email.isEmpty else { return nil }
        return validator.validate(text: email, for: .email)?.errorDescription
    }
    
    var confirmPasswordError: String? {
        guard showValidation || !confirmPassword.isEmpty else { return nil }
        return validator.validate(text: confirmPassword, for: .confirmPassword(password: password))?.errorDescription
    }
    
    var passwordRules: [PasswordRule] {
        validator.passwordRules(for: password)
    }
    
    var passwordErrorState: Bool {
        showValidation && !isPasswordValid
    }
    
    var isPasswordValid: Bool {
        validator.isPasswordValid(password)
    }
    
    var passwordStrengthText: String {
        validator.passwordStrengthText(for: password)
    }
    
    var confirmPasswordHintText: String {
        "Confirm password must match password"
    }
    
    var confirmPasswordHintColor: Color {
        if confirmPassword.isEmpty && !showValidation {
            return Color("NeutralNeutral 400")
        }
        
        return confirmPassword == password ? Color("Green200") : Color("Red400")
    }
    
    var isFormValid: Bool {
        validator.validate(text: firstName, for: .firstName) == nil &&
        validator.validate(text: lastName, for: .lastName) == nil &&
        validator.validate(text: email, for: .email) == nil &&
        validator.validate(text: confirmPassword, for: .confirmPassword(password: password)) == nil &&
        validator.isPasswordValid(password)
    }
    
    func createAccountTapped() {
        showValidation = true
        generalErrorMessage = nil
        
        guard isFormValid else { return }
        
        Task {
            await signUp()
        }
    }
    
    private func signUp() async {
        isLoading = true
        defer { isLoading = false }
        
        guard let captcha = await executeCaptcha() else { return }
        
        print("DEBUG: Doing sign up with captcha: \(captcha)")
        
        let request = SignUpRequest(
            firstName: firstName,
            lastName: lastName,
            email: email,
            password: password,
            captchaToken: captcha,
            captchaProvider: "IOS_V3"
        )
        
        do {
            _ = try await authManager.signUp(request: request)
            
            authCoordinator.push(
                .verificationCode(
                    context: VerificationContext(email: email)
                )
            )
        } catch let error as AuthError {
            generalErrorMessage = error.errorDescription
        } catch {
            generalErrorMessage = error.localizedDescription
        }
    }
    
    func clearEmailServerErrorIfNeeded() {
        if generalErrorMessage != nil {
            generalErrorMessage = nil
        }
    }
    
    func loginTapped() {
        authCoordinator.pop()
    }
    
    private func executeCaptcha() async -> String? {
        guard let recaptchaClient = self.recaptchaClient else {
            print("Client not initialized correctly.")
            return nil
        }
        
        do {
            let token = try await recaptchaClient.execute(withAction: RecaptchaAction.signup)
            return token
        } catch let error as RecaptchaError {
            print(error.errorMessage)
            return nil
        } catch {
            print("Unexpected error during captcha execution: \(error)")
            return nil
        }
    }
//    private func executeCaptcha() async -> String? {
//            do {
//                guard let siteKey = KeychainManager.shared.get(forKey: Self.recaptchaKey, service: AccessTokenManager.service) else {
//                    print("Failed to get reCAPTCHA site key from keychain")
//                    return nil
//                }
//                
//                let client = try await Recaptcha.fetchClient(withSiteKey: siteKey)
//                let token = try await client.execute(withAction: RecaptchaAction.signup)
//                
//                print("DEBUG: Generated new reCAPTCHA token")
//                return token
//                
//            } catch let error as RecaptchaError {
//                print("reCAPTCHA error: \(error.errorMessage)")
//                return nil
//            } catch {
//                print("Unexpected error during captcha execution: \(error)")
//                return nil
//            }
//        }
}
