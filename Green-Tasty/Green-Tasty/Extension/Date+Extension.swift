//
//  Date.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import Foundation

extension Date {
    var toString: String {
            let formatter = DateFormatter()
            formatter.dateFormat = "HH:mm"
            formatter.locale = Locale(identifier: "en_US_POSIX")
            return formatter.string(from: self)
        }
}
