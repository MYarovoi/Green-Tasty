//
//  UserRole.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 26.03.2026.
//

import Foundation

enum UserRole: String {
    case customer = "Customer"
    case waiter = "Waiter"
    case admin = "Admin"
    case visitor = "Visitor"
    
    static func resolve(from groups: [String]?) -> UserRole? {
        guard let groups else { return nil }
        
        return groups.compactMap(UserRole.init(rawValue:)).first
    }
}
