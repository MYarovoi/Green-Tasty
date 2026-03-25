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
    
    private let coordinator: AppCoordinator
    private var countdownTask: Task<Void, Never>?
    
    init(
        email: String,
        coordinator: AppCoordinator
    ) {
        self.email = email
        self.coordinator = coordinator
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
        
        guard codeError == nil else {
            return
        }
        
        if isCodeExpired {
            generalErrorMessage = "The verification code has expired."
            return
        }
        
        coordinator.setRoot(.login(showRegistrationSuccess: true))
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
        coordinator.setRoot(.login())
    }
    
    func clearErrorIfNeeded() {
        if generalErrorMessage != nil {
            generalErrorMessage = nil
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
