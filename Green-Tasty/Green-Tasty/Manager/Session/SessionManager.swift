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
    
    var user: AuthorizedUser?
    var token: StoredToken? = nil
    
    init(tokenManager: AccessTokenDataManager, userManager: UserManagerProtocol)  {
        self.tokenManager = tokenManager
        self.userManager = userManager
    }
    
    func startSession(accessToken: String, refreshToken: String, user: AuthorizedUser) async {
        let accessToken = StoredToken(accessToken: accessToken, refreshToken: refreshToken)
        tokenManager.setAuthorizationData(accessToken)
        
        self.user = user
        userManager.setUser(user)
    }
    
    func endSession() async {
        tokenManager.removeAccessToken()
        userManager.removeUser()
        user = nil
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
        self.user = userManager.getUser()
        self.token = tokenManager.getAuthorizationData()
    }
}
