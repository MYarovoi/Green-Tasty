//
//  SessionManager.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 16.03.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class SessionManager {
    private let tokenStorage: TokenStorageProtocol
    
    private(set) var session: UserSession?
    
    var isAuthorized: Bool {
        session != nil
    }
    
    init(tokenStorage: TokenStorageProtocol) {
        self.tokenStorage = tokenStorage
        
        if let token = tokenStorage.loadAccessToken() {
            session = UserSession(accessToken: token)
        }
    }
    
    func startSession(accessToken: String) {
        tokenStorage.saveAccessToken(accessToken)
        session = UserSession(accessToken: accessToken)
    }
    
    func endSession() {
        tokenStorage.clearAccessToken()
        session = nil
    }
}
