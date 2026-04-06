//
//  ProfileManager.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 06.04.2026.
//

import Foundation

protocol ProfileManagerProtocol {
    func fetchProfile(accessToken: String) async throws -> ProfileResponse
    func updateProfile(request: UpdateProfileRequest, accessToken: String) async throws
    func changePassword(request: ChangePasswordRequest, accessToken: String) async throws
    func uploadPhoto(data: Data, contentType: String, accessToken: String) async throws -> UploadPhotoResponse
}

enum ProfileError: LocalizedError {
    case unauthorized
    case invalidImageType
    case serverMessage(String)
    case invalidResponse
    
    var errorDescription: String? {
        switch self {
        case .unauthorized:
            return "Your session has expired. Please sign in again."
        case .invalidImageType:
            return "Only JPEG and PNG images are supported."
        case .serverMessage(let message):
            return message
        case .invalidResponse:
            return "Something went wrong. Please try again later."
        }
    }
}

struct UploadPhotoResponse: Decodable {
    let message: String?
    let photoUrl: String?
}

struct ProfileResponse: Decodable {
    let email: String?
    let firstName: String?
    let lastName: String?
    let photoUrl: String?
}

private struct ProfileErrorResponse: Decodable {
    let message: String?
    let error: String?
    let details: String?
}

final class MOCK_ProfileManager: ProfileManagerProtocol {
    func fetchProfile(accessToken: String) async throws -> ProfileResponse {
        _ = accessToken
        
        return ProfileResponse(
            email: "demo@example.com",
            firstName: "Jonson",
            lastName: "Doe",
            photoUrl: nil
        )
    }
    
    func updateProfile(request: UpdateProfileRequest, accessToken: String) async throws {
        _ = request
        _ = accessToken
    }
    
    func changePassword(request: ChangePasswordRequest, accessToken: String) async throws {
        _ = request
        _ = accessToken
    }
    
    func uploadPhoto(data: Data, contentType: String, accessToken: String) async throws -> UploadPhotoResponse {
        _ = data
        _ = contentType
        _ = accessToken
        
        return UploadPhotoResponse(
            message: "Photo uploaded successfully.",
            photoUrl: nil
        )
    }
}

final class LIVE_ProfileManager: ProfileManagerProtocol {
    private let baseURL = "https://ejd67tq0ba.execute-api.eu-west-2.amazonaws.com/api"
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    func fetchProfile(accessToken: String) async throws -> ProfileResponse {
        let url = try makeURL(path: "/profile")
        print("FETCH PROFILE URL:", url.absoluteString)
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        return try handleProfileResponse(data: data, response: response)
    }
    
    func updateProfile(request: UpdateProfileRequest, accessToken: String) async throws {
        let url = try makeURL(path: "/profile")
        print("UPDATE PROFILE URL:", url.absoluteString)
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "PUT"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.httpBody = try encoder.encode(request)
        
        print("UPDATE PROFILE BODY:", String(data: urlRequest.httpBody ?? Data(), encoding: .utf8) ?? "nil")
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        try handleEmptyResponse(data: data, response: response, requestName: "UPDATE PROFILE")
    }
    
    func changePassword(request: ChangePasswordRequest, accessToken: String) async throws {
        let url = try makeURL(path: "/profile/change-password")
        print("CHANGE PASSWORD URL:", url.absoluteString)
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.httpBody = try encoder.encode(request)
        
        print("CHANGE PASSWORD BODY:", String(data: urlRequest.httpBody ?? Data(), encoding: .utf8) ?? "nil")
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        try handleEmptyResponse(data: data, response: response, requestName: "CHANGE PASSWORD")
    }
    
    func uploadPhoto(data: Data, contentType: String, accessToken: String) async throws -> UploadPhotoResponse {
        guard contentType == "image/jpeg" || contentType == "image/png" else {
            throw ProfileError.invalidImageType
        }
        
        let url = try makeURL(
            path: "/profile/photo",
            queryItems: [
                URLQueryItem(name: "contentType", value: contentType)
            ]
        )
        print("UPLOAD PHOTO URL:", url.absoluteString)
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue(contentType, forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.httpBody = data
        
        print("UPLOAD PHOTO SIZE:", data.count)
        print("UPLOAD PHOTO CONTENT TYPE:", contentType)
        
        let (responseData, response) = try await URLSession.shared.data(for: urlRequest)
        return try handlePhotoUploadResponse(data: responseData, response: response)
    }
    
    private func makeURL(path: String, queryItems: [URLQueryItem] = []) throws -> URL {
        guard var components = URLComponents(string: "\(baseURL)\(path)") else {
            throw URLError(.badURL)
        }
        
        if !queryItems.isEmpty {
            components.queryItems = queryItems
        }
        
        guard let url = components.url else {
            throw URLError(.badURL)
        }
        
        return url
    }
    
    private func handleEmptyResponse(data: Data, response: URLResponse, requestName: String) throws {
        let httpResponse = try validatedHTTPResponse(response)
        
        print("\(requestName) STATUS:", httpResponse.statusCode)
        print("\(requestName) HEADERS:", httpResponse.allHeaderFields)
        print("\(requestName) RESPONSE:", String(data: data, encoding: .utf8) ?? "nil")
        
        switch httpResponse.statusCode {
        case 200...299:
            return
        case 401:
            throw ProfileError.unauthorized
        default:
            throw mappedServerError(from: data)
        }
    }
    
    private func handlePhotoUploadResponse(data: Data, response: URLResponse) throws -> UploadPhotoResponse {
        let httpResponse = try validatedHTTPResponse(response)
        
        print("UPLOAD PHOTO STATUS:", httpResponse.statusCode)
        print("UPLOAD PHOTO HEADERS:", httpResponse.allHeaderFields)
        print("UPLOAD PHOTO RESPONSE:", String(data: data, encoding: .utf8) ?? "nil")
        
        switch httpResponse.statusCode {
        case 200...299:
            if data.isEmpty {
                return UploadPhotoResponse(message: nil, photoUrl: nil)
            }
            
            do {
                return try decoder.decode(UploadPhotoResponse.self, from: data)
            } catch {
                print("UPLOAD PHOTO DECODING ERROR:", error)
                throw ProfileError.invalidResponse
            }
        case 401:
            throw ProfileError.unauthorized
        default:
            throw mappedServerError(from: data)
        }
    }
    
    private func handleProfileResponse(data: Data, response: URLResponse) throws -> ProfileResponse {
        let httpResponse = try validatedHTTPResponse(response)
        
        print("FETCH PROFILE STATUS:", httpResponse.statusCode)
        print("FETCH PROFILE HEADERS:", httpResponse.allHeaderFields)
        print("FETCH PROFILE RESPONSE:", String(data: data, encoding: .utf8) ?? "nil")
        
        switch httpResponse.statusCode {
        case 200...299:
            do {
                return try decoder.decode(ProfileResponse.self, from: data)
            } catch {
                print("FETCH PROFILE DECODING ERROR:", error)
                throw ProfileError.invalidResponse
            }
        case 401:
            throw ProfileError.unauthorized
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
    
    private func mappedServerError(from data: Data) -> ProfileError {
        if let errorResponse = try? decoder.decode(ProfileErrorResponse.self, from: data) {
            let messages = [
                errorResponse.message,
                errorResponse.error,
                errorResponse.details
            ]
            .compactMap { $0?.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
            
            if !messages.isEmpty {
                return .serverMessage(messages.joined(separator: "\n"))
            }
        }
        
        if let rawResponse = String(data: data, encoding: .utf8),
           !rawResponse.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return .serverMessage(rawResponse)
        }
        
        return .invalidResponse
    }
}
