//
//  UserSession.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 16.03.2026.
//

import Foundation

struct UserSession {
    let accessToken: String
    let idToken: String?
    let user: AuthorizedUser
}
