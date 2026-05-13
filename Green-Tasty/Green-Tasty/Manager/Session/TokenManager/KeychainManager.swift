//
//  KeychainManager.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 13.05.2026.
//

import Foundation
import Security

protocol KeychainManagerProtocol {
    func save(_ value: String, forKey key: String, service: String)
    func get(forKey key: String, service: String) -> String?
    func delete(forKey key: String, service: String)
}

final class MockKeychainManager: KeychainManagerProtocol {
    func save(_ value: String, forKey key: String, service: String) {
        print("DEBUG: Saving to Keychain")
    }
    
    func get(forKey key: String, service: String) -> String? {
        print("DEBUG: Getting from Keychain")
        return nil
    }
    
    func delete(forKey key: String, service: String) {
        print("DEBUG: Deleting from Keychain")
    }
}

final class KeychainManager: KeychainManagerProtocol {
    
    static let shared = KeychainManager()
    
    private init() {}
    
    func save(_ value: String, forKey key: String, service: String) {
        guard let data = value.data(using: .utf8) else { return }
        
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
            kSecValueData as String: data
        ]
        
        SecItemDelete(query as CFDictionary)
        
        let status = SecItemAdd(query as CFDictionary, nil)
        
        if status != errSecSuccess {
            print("Error saving value to Keychain: \(status)")
        }

    }
    
    func get(forKey key: String, service: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        guard status == errSecSuccess,
              let data = result as? Data,
              let value = String(data: data, encoding: .utf8) else {
            return nil
        }
        
        return value
    }
    
    func delete(forKey key: String, service: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        
        if status != errSecSuccess && status != errSecItemNotFound {
            print("Error deleting value from Keychain: \(status)")
        }
    }
}
