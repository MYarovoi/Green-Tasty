//
//  ResetPasswordRequest.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.04.2026.
//

import Foundation

struct ResetPasswordRequest: Encodable {
    let email: String
    let code: String
    let newPassword: String
}
