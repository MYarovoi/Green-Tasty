//
//  SessionManager.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 16.03.2026.
//

import Foundation
import Observation

protocol SessionManagerProtocol: AnyObject {
    var session: UserSession? { get }
    var isAuthorized: Bool { get }
    
    func startSession(accessToken: String)
    func endSession()
}

@Observable
final class SessionManager: SessionManagerProtocol {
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

final class MOCK_SessionManager: SessionManagerProtocol {
    private(set) var session: UserSession?
    
    var isAuthorized: Bool {
        session != nil
    }
    
    func startSession(accessToken: String) {
        session = UserSession(accessToken: accessToken)
    }
    
    func endSession() {
        session = nil
    }
}
