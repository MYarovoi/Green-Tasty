//
//  PasswordResetEmailSentViewModel.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.04.2026.
//

import Foundation

@MainActor
final class PasswordResetEmailSentViewModel {
    private enum Constants {
        static let navigationDelaySeconds: Duration = .seconds(2)
    }
    
    private let email: String
    private let authCoordinator: AuthCoordinator
    private var didNavigate = false
    
    init(
        email: String,
        authCoordinator: AuthCoordinator
    ) {
        self.email = email
        self.authCoordinator = authCoordinator
    }
    
    func onAppear() async {
        guard !didNavigate else { return }
        didNavigate = true
        
        do {
            try await Task.sleep(for: Constants.navigationDelaySeconds)
        } catch {
            return
        }
        
        authCoordinator.push(
            .verificationCode(
                context: VerificationContext(
                    email: email,
                    purpose: .passwordReset
                )
            )
        )
    }
}
