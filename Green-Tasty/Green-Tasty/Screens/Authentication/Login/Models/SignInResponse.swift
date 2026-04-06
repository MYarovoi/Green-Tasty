//
//  SignInResponse.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 14.03.2026.
//

import Foundation

struct SignInResponse: Decodable {
    let accessToken: String
    let idToken: String?
    let refreshToken: String?
}
