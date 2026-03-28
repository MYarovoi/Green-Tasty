//
//  ConfirmEmailRequest.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 24.03.2026.
//

import Foundation

struct ConfirmEmailRequest: Encodable {
    let email: String
    let code: String
}
