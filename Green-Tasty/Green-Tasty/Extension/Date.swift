//
//  Date.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 18.03.2026.
//

import Foundation

extension Date {
    var toString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        
        let formatted = formatter.string(from: self)
        
        return formatted
            .replacingOccurrences(of: "AM", with: "a.m.")
            .replacingOccurrences(of: "PM", with: "p.m.")
    }
}
