//
//  UpdateProfileRequest.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 01.04.2026.
//

import Foundation

struct UpdateProfileRequest: Encodable {
    let base64EncodedImage: String?
    let firstName: String
    let lastName: String
}
