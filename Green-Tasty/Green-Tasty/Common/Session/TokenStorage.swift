//
//  TokenStorage.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 16.03.2026.
//

import Foundation
import Security

protocol TokenStorageProtocol {
    func saveAccessToken(_ token: String)
    func loadAccessToken() -> String?
    
    func saveIDToken(_ token: String)
    func loadIDToken() -> String?
    
    func clearAccessToken()
    func clearIDToken()
}

final class TokenStorage: TokenStorageProtocol {
    private let service: String
    private let accessTokenAccount = "access_token"
    private let idTokenAccount = "id_token"
    
    init(service: String = Bundle.main.bundleIdentifier ?? "Green-Tasty") {
        self.service = service
    }
    
    private func save(_ token: String, for account: String) {
        let data = Data(token.utf8)
        
        let deleteQuery: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]
        
        SecItemDelete(deleteQuery as CFDictionary)
        
        let addQuery: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: data
        ]
        
        SecItemAdd(addQuery as CFDictionary, nil)
    }

    private func loadToken(for account: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var result: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        guard status == errSecSuccess,
              let data = result as? Data,
              let token = String(data: data, encoding: .utf8) else {
            return nil
        }
        
        return token
    }

    private func clearToken(for account: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]
        
        SecItemDelete(query as CFDictionary)
    }
    
    func saveAccessToken(_ token: String) {
        save(token, for: accessTokenAccount)
    }
    
    func saveIDToken(_ token: String) {
        save(token, for: idTokenAccount)
    }
    
    func loadAccessToken() -> String? {
        loadToken(for: accessTokenAccount)
    }
    
    func loadIDToken() -> String? {
        loadToken(for: idTokenAccount)
    }
    
    func clearAccessToken() {
        clearToken(for: accessTokenAccount)
    }
    
    func clearIDToken() {
        clearToken(for: idTokenAccount)
    }
}
