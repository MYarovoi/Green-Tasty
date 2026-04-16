//
//  UserManager.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 07.04.2026.
//

import Foundation

protocol UserManagerProtocol {
    func setUser(_ isUserAuthorized: Bool)
    func getUser() -> Bool
    func removeUser()
}

final class UserManager: UserManagerProtocol {
    func setUser(_ isUserAuthorized: Bool) {
        UserDefaults.standard.set(isUserAuthorized, forKey: "authorizedUser")
    }
    
    func getUser() -> Bool {
        return UserDefaults.standard.bool(forKey: "authorizedUser")
    }
    
    func removeUser() {
        UserDefaults.standard.removeObject(forKey: "authorizedUser")
    }
}
