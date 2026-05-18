//
//  SignUpRequest.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 14.03.2026.
//

import Foundation

struct SignUpRequest: Codable {
    let firstName: String
    let lastName: String
    let email: String
    let password: String
    let captchaToken: String
    let captchaProvider: String
}
