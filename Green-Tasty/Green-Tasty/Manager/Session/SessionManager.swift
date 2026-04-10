//
//  SessionManager.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 16.03.2026.
//

import Foundation

enum SessionError: Error {
    case missingRefreshToken
    case invalidToken
    case sessionExpired
}

@Observable
final class SessionManager {
    let tokenManager: AccessTokenDataManager
    let userManager: UserManagerProtocol
    
    var isUserAuthorized: Bool = false
    var token: StoredToken? = nil
    
    init(tokenManager: AccessTokenDataManager, userManager: UserManagerProtocol)  {
        self.tokenManager = tokenManager
        self.userManager = userManager
    }
    
    func startSession(accessToken: String, refreshToken: String, isUserAuthorized: Bool) async {
        let token = StoredToken(accessToken: accessToken, refreshToken: refreshToken)
        tokenManager.setAuthorizationData(token)
        self.token = token
        
        self.isUserAuthorized = isUserAuthorized
        userManager.setUser(isUserAuthorized)
    }
    
    func endSession() async {
        tokenManager.removeAccessToken()
        tokenManager.removeRefreshToken()
        
        userManager.removeUser()
        isUserAuthorized = false
    }
    
    func refreshToken() async throws {
        guard let refreshToken = token?.refreshToken else {
            throw SessionError.missingRefreshToken
        }
        let newAccessToken = try await tokenManager.refreshToken(refreshToken)
        tokenManager.setAuthorizationData(newAccessToken)
        self.token = newAccessToken
    }
    
    func appLaunch() {
        self.isUserAuthorized = userManager.getUser()
        self.token = tokenManager.getAuthorizationData()
    }
}
