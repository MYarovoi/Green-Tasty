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
    case serverMessage(String)
    case invalidResponse
    
    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return "Incorrect email or password. Try again or create an account."
        case .accountLocked:
            return "Your account is temporarily locked due to multiple failed login attempts. Please try again later."
        case .emailAlreadyExists:
            return "A user with this email address already exists."
        case .serverMessage(let message):
            return message
        case .invalidResponse:
            return "Something went wrong. Please try again later."
        }
    }
}

private struct MockRegisteredUser {
    let firstName: String
    let lastName: String
    let email: String
    let password: String
}

final class MOCK_AuthManager: AuthManagerProtocol {
    private static var registeredUsers: [String: MockRegisteredUser] = [
        "existing@demo.com": MockRegisteredUser(
            firstName: "Existing",
            lastName: "User",
            email: "existing@demo.com",
            password: "TempPass123!"
        )
    ]
    
    func signIn(request: SignInRequest) async throws -> SignInResponse {
        if request.email == "loked@demo.com" {
            throw AuthError.accountLocked
        }
        
        guard let user = Self.registeredUsers[request.email] else {
            throw AuthError.invalidCredentials
        }
        
        guard user.password == request.password else {
            throw AuthError.invalidCredentials
        }
        
        return SignInResponse(
            accessToken: "mock_access_token",
            username: "\(user.firstName) \(user.lastName)",
            role: "CLIENT"
        )
    }
    
    func signUp(request: SignUpRequest) async throws -> SignupSuccessResponse {
        if Self.registeredUsers[request.email] != nil {
            throw AuthError.emailAlreadyExists
        }
        
        let newUser = MockRegisteredUser(
            firstName: request.firstName,
            lastName: request.lastName,
            email: request.email,
            password: request.password
        )
        
        Self.registeredUsers[request.email] = newUser
        
        return SignupSuccessResponse(
            message: "User registered successfully",
            userId: UUID().uuidString
        )
    }
}
