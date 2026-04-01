//
//  VerificationCodeViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 23.03.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class VerificationCodeViewModel {
    private enum Constants {
        static let resendSeconds = 59
    }
    
    let email: String
    
    var code = ""
    var showValidation = false
    var isLoading = false
    var generalErrorMessage: String?
    var remainingSeconds = Constants.resendSeconds
    var isCodeExpired = false
    
    private let authManager: AuthManagerProtocol
    private let authCoordinator: AuthCoordinator
    private var countdownTask: Task<Void, Never>?
    
    init(
        email: String,
        authManager: AuthManagerProtocol,
        authCoordinator: AuthCoordinator
    ) {
        self.email = email
        self.authManager = authManager
        self.authCoordinator = authCoordinator
    }
    
    var codeError: String? {
        if let generalErrorMessage, !generalErrorMessage.isEmpty {
            return generalErrorMessage
        }
        
        guard showValidation || !code.isEmpty else {
             return nil
        }
        
        if code.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "Verification code is required"
        }
        
        return nil
    }
    
    var resendText: String {
        "Not received yet? Resend in \(remainingSeconds) seconds"
    }
    
    var descriptionText: String {
        "The verification code has been sent to your email to {\(email)}. Please enter the code from the email."
    }
    
    func onAppear() {
        startCountdown()
    }
    
    func onDisappear() {
        countdownTask?.cancel()
    }
    
    func continueTapped() {
        showValidation = true
        generalErrorMessage = nil
        
        guard codeError == nil else {
            return
        }
        
        if isCodeExpired {
            generalErrorMessage = "The verification code has expired."
            return
        }
        
        Task {
            await confirmEmail()
        }
    }
    
    func resendTapped() {
        code = ""
        showValidation = false
        generalErrorMessage = nil
        isCodeExpired = false
        remainingSeconds = Constants.resendSeconds
        
        startCountdown()
    }
    
    func loginTapped() {
        authCoordinator.setRoot(.login())
    }
    
    func clearErrorIfNeeded() {
        if generalErrorMessage != nil {
            generalErrorMessage = nil
        }
    }
    
    private func confirmEmail() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let request = ConfirmEmailRequest(
                email: email,
                code: code.trimmingCharacters(in: .whitespacesAndNewlines)
            )
            
            _ = try await authManager.confirmEmail(request: request)
            
            authCoordinator.setRoot(.login(showRegistrationSuccess: true))
        } catch let error as AuthError {
            generalErrorMessage = error.errorDescription
        } catch {
            generalErrorMessage = error.localizedDescription
        }
    }

    
    private func startCountdown() {
        countdownTask?.cancel()
        
        countdownTask = Task { [weak self] in
            guard let self else { return }
            
            while !Task.isCancelled && remainingSeconds > 0 {
                try? await Task.sleep(for: .seconds(1))
                guard !Task.isCancelled else { return }
                remainingSeconds -= 1
            }
            
            guard !Task.isCancelled else { return }
            
            isCodeExpired = true
            generalErrorMessage = "The verification code has expired."
        }
    }
}
