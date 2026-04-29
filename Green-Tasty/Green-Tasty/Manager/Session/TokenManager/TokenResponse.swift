//
//  TokenResponse.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 07.04.2026.
//

import Foundation

struct TokenResponse: Codable {
    let accessToken: String
    let refreshToken: String?
    let expiresIn: Int?
}
