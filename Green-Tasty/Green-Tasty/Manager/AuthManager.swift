//
//  AuthManager.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 14.03.2026.
//

import Foundation

protocol AuthManagerProtocol {
    func signIn(request: SignInRequest) async throws -> SignInResponse
    func signUp(request: SignUpRequest) async throws -> SignupSuccessResponse
}

enum AuthError: LocalizedError {
    case invalidCredentials
    case accountLocked
    case emailAlreadyExists
    
    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return "Incorrect email or password. Try again or create an account."
        case .accountLocked:
            return "Your account is temporarily locked due to multiple failed login attempts. Please try again later."
        case .emailAlreadyExists:
            return "A user with this email address already exists."
        }
    }
}

final class MOCK_AuthManager: AuthManagerProtocol {
    func signIn(request: SignInRequest) async throws -> SignInResponse {
        if request.email == "loked@demo.com" {
            throw AuthError.accountLocked
        }
        
        if request.email == "wrong@demo.com" || request.password == "wrong" {
            throw AuthError.invalidCredentials
        }
        
        return SignInResponse(
            accessToken: "mock_access_token",
            username: "Demo User",
            role: "custumer"
        )
    }
    
    func signUp(request: SignUpRequest) async throws -> SignupSuccessResponse {
        if request.email == "existing@demo.com" {
            throw AuthError.emailAlreadyExists
        }
        
        return SignupSuccessResponse(
            message: "User registered successfully"
        )
    }
}
