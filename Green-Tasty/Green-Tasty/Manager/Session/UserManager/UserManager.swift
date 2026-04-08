//
//  UserManager.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 07.04.2026.
//

import Foundation

protocol UserManagerProtocol {
    func setUser(_ user: AuthorizedUser)
    func getUser() -> AuthorizedUser?
    func removeUser()
}

final class UserManager: UserManagerProtocol {
    func setUser(_ user: AuthorizedUser) {
        guard let encoded = try? JSONEncoder().encode(user) else { return }
        UserDefaults.standard.set(encoded, forKey: "authorizedUser")
    }
    
    func getUser() -> AuthorizedUser? {
        guard let data = UserDefaults.standard.data(forKey: "authorizedUser") else {
            return nil
        }
        return try? JSONDecoder().decode(AuthorizedUser.self, from: data)
    }
    
    func removeUser() {
        UserDefaults.standard.removeObject(forKey: "authorizedUser")
    }
}
