//
//  AccessTokenDataManager.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 07.04.2026.
//

import Foundation

protocol AccessTokenDataManager {
    func getAuthorizationData() -> StoredToken?
    func setAuthorizationData(_ authorizationData: StoredToken)
    func removeAccessToken()
    func removeRefreshToken()
    func refreshToken(_ refreshToken: String) async throws -> StoredToken
}

final class AccessTokenManager: AccessTokenDataManager {
    static let service = "green-tasty"
    private let accessTokenKey = "accessToken"
    private let refreshTokenKey = "refreshToken"

    func getAuthorizationData() -> StoredToken? {
        guard let accessToken = KeychainManager.shared.get(forKey: accessTokenKey, service: Self.service),
              let refreshToken = KeychainManager.shared.get(forKey: refreshTokenKey, service: Self.service)
        else {
            return nil
        }
        return StoredToken(accessToken: accessToken, refreshToken: refreshToken)
    }

    func setAuthorizationData(_ authorizationData: StoredToken) {
        let accessToken = authorizationData.accessToken
        KeychainManager.shared.save(accessToken, forKey: accessTokenKey, service: Self.service)

        let refreshToken = authorizationData.refreshToken
        KeychainManager.shared.save(refreshToken, forKey: refreshTokenKey, service: Self.service)
    }

    func removeAccessToken() {
        KeychainManager.shared.delete(forKey: accessTokenKey, service: Self.service)
    }

    func removeRefreshToken() {
        KeychainManager.shared.delete(forKey: refreshTokenKey, service: Self.service)
    }

    func refreshToken(_ refreshToken: String) async throws -> StoredToken {
        guard let url = URL(string: "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api/auth/refresh") else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = ["refreshToken": refreshToken]
        request.httpBody = try JSONEncoder().encode(body)

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.userAuthenticationRequired)
        }

        let decoded = try JSONDecoder().decode(TokenResponse.self, from: data)
        let accessToken = decoded.accessToken
        let resolvedRefreshToken = decoded.refreshToken ?? refreshToken

        KeychainManager.shared.save(accessToken, forKey: accessTokenKey, service: Self.service)
        KeychainManager.shared.save(resolvedRefreshToken, forKey: refreshTokenKey, service: Self.service)

        return StoredToken(accessToken: accessToken, refreshToken: resolvedRefreshToken)
    }

    private func saveToken(_ token: String, forKey key: String) {
        guard let data = token.data(using: .utf8) else { return }

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: Self.service,
            kSecAttrAccount as String: key,
            kSecValueData as String: data,
        ]

        SecItemDelete(query as CFDictionary)

        let status = SecItemAdd(query as CFDictionary, nil)

        if status != errSecSuccess {
            print("Error saving token to Keychain: \(status)")
        }
    }

    private func getToken(forKey key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: Self.service,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne,
        ]

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard status == errSecSuccess,
              let data = result as? Data,
              let token = String(data: data, encoding: .utf8)
        else {
            return nil
        }

        return token
    }

    private func deleteToken(forKey key: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: Self.service,
            kSecAttrAccount as String: key,
        ]

        let status = SecItemDelete(query as CFDictionary)

        if status != errSecSuccess, status != errSecItemNotFound {
            print("Error deleting token from Keychain: \(status)")
        }
    }
}
