//
//  UpdateProfileRequest.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 01.04.2026.
//

import Foundation

struct UpdateProfileRequest: Encodable {
    let base64ebcodedImage: String?
    let firstName: String
    let lastName: String
}
