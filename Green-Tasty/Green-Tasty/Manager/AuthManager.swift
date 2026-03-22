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

private struct MockSignInRequest: Decodable {
    let email: String
    let password: String
}

private struct MockSignUpRequest: Decodable {
    let firstName: String?
    let lastName: String?
    let email: String
    let password: String?
    let confirmPassword: String?
}

final class MOCK_AuthManager: AuthManagerProtocol {
    func signIn(request: SignInRequest) async throws -> SignInResponse {
        if request.email == "loked@demo.com" {
            throw AuthError.accountLocked
        }
        
        guard let url = Bundle.main.url(forResource: "sign_in_request", withExtension: "json") else {
            throw URLError(.fileDoesNotExist)
        }
        
        let data = try Data(contentsOf: url)
        let mockRequest = try JSONDecoder().decode(MockSignInRequest.self, from: data)
        
        guard mockRequest.email == request.email,
              mockRequest.password == request.password else {
            throw AuthError.invalidCredentials
        }
        
        return SignInResponse(
            accessToken: "mock_access_token",
            username: "Demo User",
            role: "CLIENT"
        )
    }
    
    func signUp(request: SignUpRequest) async throws -> SignupSuccessResponse {
        guard let url = Bundle.main.url(forResource: "sign_up_request", withExtension: "json") else {
            throw URLError(.fileDoesNotExist)
        }
        
        let data = try Data(contentsOf: url)
        let mockRequest = try JSONDecoder().decode(MockSignUpRequest.self, from: data)
        
        if mockRequest.email == request.email {
            throw AuthError.emailAlreadyExists
        }
        
        return SignupSuccessResponse(
            message: "User registered successfully",
            userId: UUID().uuidString
        )
    }
}
