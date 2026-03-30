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
    func confirmEmail(request: ConfirmEmailRequest) async throws -> ConfirmEmailResponse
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
}

private struct AuthErrorResponse: Decodable {
    let message: String?
}

final class MOCK_AuthManager: AuthManagerProtocol {
    func signIn(request: SignInRequest) async throws -> SignInResponse {
        if request.email == "loked@demo.com" {
            throw AuthError.accountLocked
        }
        
        guard let requestURL = Bundle.main.url(forResource: "sign_in_request", withExtension: "json") else {
            throw URLError(.fileDoesNotExist)
        }
        
        let requestData = try Data(contentsOf: requestURL)
        let mockRequest = try JSONDecoder().decode(MockSignInRequest.self, from: requestData)
        
        guard mockRequest.email == request.email,
              mockRequest.password == request.password else {
            throw AuthError.invalidCredentials
        }
        
        guard let responseURL = Bundle.main.url(forResource: "sign_in_success", withExtension: "json") else {
            throw URLError(.fileDoesNotExist)
        }
        
        let responseData = try Data(contentsOf: responseURL)
        return try JSONDecoder().decode(SignInResponse.self, from: responseData)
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
            message: "User registered successfully"
        )
    }
    
    func confirmEmail(request: ConfirmEmailRequest) async throws -> ConfirmEmailResponse {
        guard !request.code.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw AuthError.serverMessage("Verification code is required")
        }
        
        return ConfirmEmailResponse(message: "Email confirmed successfully")
    }
}

final class LIVE_AuthManager: AuthManagerProtocol {
    private let baseURL = "https://z2nyxet878.execute-api.eu-west-2.amazonaws.com/api11"
    private let decoder = JSONDecoder()
    private let encoder = JSONEncoder()
    
    func signIn(request: SignInRequest) async throws -> SignInResponse {
        let url = try makeURL(path: "/auth/signin")
        print("SIGN IN URL:", url.absoluteString)
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.httpBody = try encoder.encode(request)
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        return try handleSignInResponse(data: data, response: response)
    }
    
    func signUp(request: SignUpRequest) async throws -> SignupSuccessResponse {
        let url = try makeURL(path: "/auth/signup")
        print("SIGN UP URL:", url.absoluteString)
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.httpBody = try encoder.encode(request)
        
        let body = String(data: urlRequest.httpBody ?? Data(), encoding: .utf8) ?? "nil"
        print("SIGN UP BODY:", body)
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        return try handleSignUpResponse(data: data, response: response)
    }
    
    func confirmEmail(request: ConfirmEmailRequest) async throws -> ConfirmEmailResponse {
        let url = try makeURL(path: "/auth/confirm")
        print("CONFIRM URL:", url.absoluteString)
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.httpBody = try encoder.encode(request)
        
        print("CONFIRM BODY:", String(data: urlRequest.httpBody ?? Data(), encoding: .utf8) ?? "nil")
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        return try handleConfirmResponse(data: data, response: response)
    }
    
    private func makeURL(path: String) throws -> URL {
        guard let url = URL(string: "\(baseURL)\(path)") else {
            throw URLError(.badURL)
        }
        
        return url
    }
    
    private func handleSignUpResponse(data: Data, response: URLResponse) throws -> SignupSuccessResponse {
        let httpResponse = try validatedHTTPResponse(response)
        
        print("SIGN UP STATUS:", httpResponse.statusCode)
        print("SIGN UP HEADERS:", httpResponse.allHeaderFields)
        print("SIGN UP RESPONSE:", String(data: data, encoding: .utf8) ?? "nil")
        
        switch httpResponse.statusCode {
        case 200...299:
            do {
                return try decoder.decode(SignupSuccessResponse.self, from: data)
            } catch {
                print("SIGN UP DECODING ERROR:", error)
                throw AuthError.invalidResponse
            }
        case 409:
            throw AuthError.emailAlreadyExists
        default:
            throw mappedServerError(from: data)
        }
    }
    
    private func handleConfirmResponse(data: Data, response: URLResponse) throws -> ConfirmEmailResponse {
        let httpResponse = try validatedHTTPResponse(response)
        
        print("CONFIRM STATUS:", httpResponse.statusCode)
        print("CONFIRM HEADERS:", httpResponse.allHeaderFields)
        print("CONFIRM RESPONSE:", String(data: data, encoding: .utf8) ?? "nil")
        
        switch httpResponse.statusCode {
        case 200...299:
            if data.isEmpty {
                return ConfirmEmailResponse(message: nil)
            }
            
            return (try? decoder.decode(ConfirmEmailResponse.self, from: data))
                ?? ConfirmEmailResponse(message: nil)
        default:
            throw mappedServerError(from: data)
        }
    }
    
    private func handleSignInResponse(data: Data, response: URLResponse) throws -> SignInResponse {
        let httpResponse = try validatedHTTPResponse(response)
        
        print("SIGN IN STATUS:", httpResponse.statusCode)
        
        switch httpResponse.statusCode {
        case 200...299:
            do {
                return try decoder.decode(SignInResponse.self, from: data)
            } catch {
                print("SIGN IN DECODING ERROR:", error)
                throw AuthError.invalidResponse
            }
        case 401:
            throw AuthError.invalidCredentials
        case 423:
            throw AuthError.accountLocked
        default:
            throw mappedServerError(from: data)
        }
    }
    
    private func validatedHTTPResponse(_ response: URLResponse) throws -> HTTPURLResponse {
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        return httpResponse
    }
    
    private func mappedServerError(from data: Data) -> AuthError {
        if let errorResponse = try? decoder.decode(AuthErrorResponse.self, from: data),
           let message = errorResponse.message,
           !message.isEmpty {
            return .serverMessage(message)
        }
        
        return .invalidResponse
    }
}
