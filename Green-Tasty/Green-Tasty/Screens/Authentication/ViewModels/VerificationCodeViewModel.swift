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
        static let expirationSeconds = 15 * 60
    }

    let email: String

    var code = ""
    var showValidation = false
    var isLoading = false
    var generalErrorMessage: String?
    var remainingSeconds = Constants.resendSeconds
    var isCodeExpired = false

    private let purpose: VerificationPurpose
    private let authManager: AuthManagerProtocol
    private let authCoordinator: AuthCoordinator
    private var resendCountdownTask: Task<Void, Never>?
    private var expirationCountdownTask: Task<Void, Never>?

    init(
        context: VerificationContext,
        authManager: AuthManagerProtocol,
        authCoordinator: AuthCoordinator
    ) {
        self.email = context.email
        self.purpose = context.purpose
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

    var canResend: Bool {
        remainingSeconds == 0
    }

    var resendText: String {
        "Not received yet? Resend in \(remainingSeconds) seconds"
    }

    var descriptionText: String {
        "The verification code has been sent to your email to {\(email)}."
    }

    var showsFooter: Bool {
        purpose == .registration
    }

    func onAppear() {
        startCountdowns()
    }

    func onDisappear() {
        resendCountdownTask?.cancel()
        expirationCountdownTask?.cancel()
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

        switch purpose {
        case .registration:
            Task {
                await confirmEmail()
            }
        case .passwordReset:
            authCoordinator.push(
                .resetPassword(
                    email: email,
                    code: code.trimmingCharacters(in: .whitespacesAndNewlines)
                )
            )
        }
    }

    func resendTapped() {
        guard canResend else { return }

        Task {
            await resendCode()
        }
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

    private func resendCode() async {
        isLoading = true
        defer { isLoading = false }

        do {
            try await authManager.resendCode(
                request: ResendCodeRequest(email: email)
            )

            code = ""
            showValidation = false
            generalErrorMessage = nil
            isCodeExpired = false
            remainingSeconds = Constants.resendSeconds

            startCountdowns()
        } catch let error as AuthError {
            generalErrorMessage = error.errorDescription
        } catch {
            generalErrorMessage = error.localizedDescription
        }
    }

    private func startCountdowns() {
        startResendCountdown()
        startExpirationCountdown()
    }

    private func startResendCountdown() {
        resendCountdownTask?.cancel()

        resendCountdownTask = Task { [weak self] in
            guard let self else { return }

            while !Task.isCancelled && remainingSeconds > 0 {
                try? await Task.sleep(for: .seconds(1))
                guard !Task.isCancelled else { return }
                remainingSeconds -= 1
            }
        }
    }

    private func startExpirationCountdown() {
        expirationCountdownTask?.cancel()

        expirationCountdownTask = Task { [weak self] in
            guard let self else { return }

            try? await Task.sleep(for: .seconds(Constants.expirationSeconds))
            guard !Task.isCancelled else { return }

            isCodeExpired = true
            generalErrorMessage = "The verification code has expired."
        }
    }
}
