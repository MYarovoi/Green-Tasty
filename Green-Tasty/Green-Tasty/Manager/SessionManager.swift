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
    
    func startSession(accessToken: String, idToken: String?, user: AuthorizedUser)
    func updateUser(_ user: AuthorizedUser)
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
        
        if let accessToken = tokenStorage.loadAccessToken() {
            let idToken = tokenStorage.loadIDToken()
            let payload = JWTDecoder.decodePayload(idToken ?? accessToken)
            
            let groups = payload?["cognito:groups"] as? [String]
            let email = payload?["email"] as? String
            let id = payload?["sub"] as? String
            let role = UserRole.resolve(from: groups)

            let firstName = payload?["given_name"] as? String ?? payload?["firstName"] as? String

            let lastName = payload?["family_name"] as? String ?? payload?["lastName"] as? String

            let picture = payload?["picture"] as? String ?? payload?["photoUrl"] as? String

            let user = AuthorizedUser(
                id: id,
                email: email,
                role: role,
                firstName: firstName,
                lastName: lastName,
                photoURL: picture
            )

            session = UserSession(
                accessToken: accessToken,
                idToken: idToken,
                user: user
            )
        }
    }
    
    func startSession(accessToken: String, idToken: String?, user: AuthorizedUser) {
        tokenStorage.saveAccessToken(accessToken)
        
        if let idToken {
            tokenStorage.saveIDToken(idToken)
        } else {
            tokenStorage.clearIDToken()
        }
        
        session = UserSession(
            accessToken: accessToken,
            idToken: idToken,
            user: user
        )
    }

    func updateUser(_ user: AuthorizedUser) {
        guard let session else {
            return
        }
        
        self.session = UserSession(
            accessToken: session.accessToken,
            idToken: session.idToken,
            user: user
        )
    }

    func endSession() {
        tokenStorage.clearAccessToken()
        tokenStorage.clearIDToken()
        session = nil
    }
}

final class MOCK_SessionManager: SessionManagerProtocol {
    private(set) var session: UserSession?
    
    var isAuthorized: Bool {
        session != nil
    }
    
    func startSession(accessToken: String, idToken: String?, user: AuthorizedUser) {
        session = UserSession(
            accessToken: accessToken,
            idToken: idToken,
            user: user
        )
    }
    
    func updateUser(_ user: AuthorizedUser) {
        guard let session else {
            return
        }
        
        self.session = UserSession(
            accessToken: session.accessToken,
            idToken: session.idToken,
            user: user
        )
    }
    
    func endSession() {
        session = nil
    }
}
