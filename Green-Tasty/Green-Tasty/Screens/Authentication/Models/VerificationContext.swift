//
//  VerificationContext.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 23.03.2026.
//

import Foundation

enum VerificationPurpose: Hashable {
    case registration
    case passwordReset
}

struct VerificationContext: Hashable {
    let email: String
    let purpose: VerificationPurpose
    
    init(email: String, purpose: VerificationPurpose = .registration) {
        self.email = email
        self.purpose = purpose
    }
}
