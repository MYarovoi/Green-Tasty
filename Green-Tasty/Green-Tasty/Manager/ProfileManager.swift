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
    func changeEmail(request: ChangeEmailRequest, accessToken: String) async throws
    func confirmEmail(request: ConfirmProfileEmailRequest, accessToken: String) async throws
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

private struct ProfileErrorResponse: Decodable {
    let message: String?
    let error: String?
    let details: String?
    let errors: [String: String]?
}

final class MockProfileManager: ProfileManagerProtocol {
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
    
    func changeEmail(request: ChangeEmailRequest, accessToken: String) async throws {
        _ = request
        _ = accessToken
    }
    
    func confirmEmail(request: ConfirmProfileEmailRequest, accessToken: String) async throws {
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

final class LiveProfileManager: ProfileManagerProtocol {
    private let baseURL = "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api"
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    private let sessionManager: SessionManager

    init(sessionManager: SessionManager) {
        self.sessionManager = sessionManager
    }

    func fetchProfile(accessToken: String) async throws -> ProfileResponse {
        let (data, response) = try await performFetchProfileRequest(accessToken: accessToken)

        if let httpResponse = response as? HTTPURLResponse,
           httpResponse.statusCode == 401 {
            try await sessionManager.refreshToken()

            guard let newAccessToken = sessionManager.token?.accessToken else {
                throw ProfileError.unauthorized
            }

            let (newData, newResponse) = try await performFetchProfileRequest(accessToken: newAccessToken)
            return try handleProfileResponse(data: newData, response: newResponse)
        }

        return try handleProfileResponse(data: data, response: response)
    }

    func updateProfile(request: UpdateProfileRequest, accessToken: String) async throws {
        let (data, response) = try await performUpdateProfileRequest(
            request: request,
            accessToken: accessToken
        )

        if let httpResponse = response as? HTTPURLResponse,
           httpResponse.statusCode == 401 {
            try await sessionManager.refreshToken()

            guard let newAccessToken = sessionManager.token?.accessToken else {
                throw ProfileError.unauthorized
            }

            let (newData, newResponse) = try await performUpdateProfileRequest(
                request: request,
                accessToken: newAccessToken
            )

            try handleEmptyResponse(data: newData, response: newResponse, requestName: "UPDATE PROFILE")
            return
        }

        try handleEmptyResponse(data: data, response: response, requestName: "UPDATE PROFILE")
    }

    func changePassword(request: ChangePasswordRequest, accessToken: String) async throws {
        let (data, response) = try await performChangePasswordRequest(
            request: request,
            accessToken: accessToken
        )

        if let httpResponse = response as? HTTPURLResponse,
           httpResponse.statusCode == 401 {
            try await sessionManager.refreshToken()

            guard let newAccessToken = sessionManager.token?.accessToken else {
                throw ProfileError.unauthorized
            }

            let (newData, newResponse) = try await performChangePasswordRequest(
                request: request,
                accessToken: newAccessToken
            )

            try handleEmptyResponse(data: newData, response: newResponse, requestName: "CHANGE PASSWORD")
            return
        }

        try handleEmptyResponse(data: data, response: response, requestName: "CHANGE PASSWORD")
    }
    
    func changeEmail(request: ChangeEmailRequest, accessToken: String) async throws {
        let (data, response) = try await performChangeEmailRequest(
            request: request,
            accessToken: accessToken
        )
        
        if let httpResponse = response as? HTTPURLResponse,
           httpResponse.statusCode == 401 {
            try await sessionManager.refreshToken()
            
            guard let newAccessToken = sessionManager.token?.accessToken else {
                throw ProfileError.unauthorized
            }
            
            let (newData, newResponse) = try await performChangeEmailRequest(
                request: request,
                accessToken: newAccessToken
            )
            
            try handleEmptyResponse(data: newData, response: newResponse, requestName: "CHANGE EMAIL")
            return
        }
        
        try handleEmptyResponse(data: data, response: response, requestName: "CHANGE EMAIL")
    }
    
    func confirmEmail(request: ConfirmProfileEmailRequest, accessToken: String) async throws {
        let (data, response) = try await performConfirmEmailRequest(
            request: request,
            accessToken: accessToken
        )
        
        if let httpResponse = response as? HTTPURLResponse,
           httpResponse.statusCode == 401 {
            try await sessionManager.refreshToken()
            
            guard let newAccessToken = sessionManager.token?.accessToken else {
                throw ProfileError.unauthorized
            }
            
            let (newData, newResponse) = try await performConfirmEmailRequest(
                request: request,
                accessToken: newAccessToken
            )
            
            try handleEmptyResponse(data: newData, response: newResponse, requestName: "CONFIRM EMAIL")
            return
        }
        
        try handleEmptyResponse(data: data, response: response, requestName: "CONFIRM EMAIL")
    }

    func uploadPhoto(data: Data, contentType: String, accessToken: String) async throws -> UploadPhotoResponse {
        guard contentType == "image/jpeg" || contentType == "image/png" else {
            throw ProfileError.invalidImageType
        }

        let (responseData, response) = try await performUploadPhotoRequest(
            data: data,
            contentType: contentType,
            accessToken: accessToken
        )

        if let httpResponse = response as? HTTPURLResponse,
           httpResponse.statusCode == 401 {
            try await sessionManager.refreshToken()

            guard let newAccessToken = sessionManager.token?.accessToken else {
                throw ProfileError.unauthorized
            }

            let (newResponseData, newResponse) = try await performUploadPhotoRequest(
                data: data,
                contentType: contentType,
                accessToken: newAccessToken
            )

            return try handlePhotoUploadResponse(data: newResponseData, response: newResponse)
        }

        return try handlePhotoUploadResponse(data: responseData, response: response)
    }

    private func performFetchProfileRequest(accessToken: String) async throws -> (Data, URLResponse) {
        let url = try makeURL(path: "/profile")

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")

        return try await URLSession.shared.data(for: urlRequest)
    }

    private func performUpdateProfileRequest(
        request: UpdateProfileRequest,
        accessToken: String
    ) async throws -> (Data, URLResponse) {
        let url = try makeURL(path: "/profile")

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "PUT"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.httpBody = try encoder.encode(request)

        return try await URLSession.shared.data(for: urlRequest)
    }

    private func performChangePasswordRequest(
        request: ChangePasswordRequest,
        accessToken: String
    ) async throws -> (Data, URLResponse) {
        let url = try makeURL(path: "/profile/change-password")

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.httpBody = try encoder.encode(request)

        return try await URLSession.shared.data(for: urlRequest)
    }
    
    private func performChangeEmailRequest(
        request: ChangeEmailRequest,
        accessToken: String
    ) async throws -> (Data, URLResponse) {
        let url = try makeURL(path: "/profile/change-email")
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.httpBody = try encoder.encode(request)
        
        return try await URLSession.shared.data(for: urlRequest)
    }
    
    private func performConfirmEmailRequest(
        request: ConfirmProfileEmailRequest,
        accessToken: String
    ) async throws -> (Data, URLResponse) {
        let url = try makeURL(path: "/profile/confirm-email")
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.httpBody = try encoder.encode(request)
        
        return try await URLSession.shared.data(for: urlRequest)
    }

    private func performUploadPhotoRequest(
        data: Data,
        contentType: String,
        accessToken: String
    ) async throws -> (Data, URLResponse) {
        let boundary = UUID().uuidString
        let url = try makeURL(path: "/profile/photo")

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        urlRequest.httpBody = makeMultipartBody(
            data: data,
            boundary: boundary,
            fileName: "profile-photo.\(fileExtension(for: contentType))",
            contentType: contentType
        )

        return try await URLSession.shared.data(for: urlRequest)
    }
    
    private func makeMultipartBody(
        data: Data,
        boundary: String,
        fileName: String,
        contentType: String
    ) -> Data {
        var body = Data()
        let lineBreak = "\r\n"

        body.append(Data("--\(boundary)\(lineBreak)".utf8))
        body.append(Data("Content-Disposition: form-data; name=\"file\"; filename=\"\(fileName)\"\(lineBreak)".utf8))
        body.append(Data("Content-Type: \(contentType)\(lineBreak)\(lineBreak)".utf8))
        body.append(data)
        body.append(Data(lineBreak.utf8))
        body.append(Data("--\(boundary)--\(lineBreak)".utf8))

        return body
    }

    private func fileExtension(for contentType: String) -> String {
        switch contentType {
        case "image/png":
            return "png"
        default:
            return "jpg"
        }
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
            
            let fieldErrors = errorResponse.errors?.values
                .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
                .filter { !$0.isEmpty } ?? []
            
            let allMessages = messages + fieldErrors

            if !allMessages.isEmpty {
                return .serverMessage(allMessages.joined(separator: "\n"))
            }
        }

        if let rawResponse = String(data: data, encoding: .utf8),
           !rawResponse.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return .serverMessage(rawResponse)
        }

        return .invalidResponse
    }
}
