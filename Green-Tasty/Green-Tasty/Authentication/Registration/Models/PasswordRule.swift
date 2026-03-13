//
//  PasswordRule.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 10.03.2026.
//

import Foundation

struct PasswordRule: Identifiable {
    let id = UUID()
    let title: String
    let isValid: Bool
}
