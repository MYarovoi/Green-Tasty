//
//  ProfileResponse.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 14.04.2026.
//

import Foundation

struct ProfileResponse: Codable {
    let email: String?
    let firstName: String?
    let lastName: String?
    let photoUrl: String?
}
