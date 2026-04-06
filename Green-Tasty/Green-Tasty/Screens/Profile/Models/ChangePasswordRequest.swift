//
//  ChangePasswordRequest.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 01.04.2026.
//

import Foundation

struct ChangePasswordRequest: Encodable {
    let oldPassword: String
    let newPassword: String
}
