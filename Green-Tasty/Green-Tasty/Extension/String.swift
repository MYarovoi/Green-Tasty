//
//  String.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 18.03.2026.
//

import Foundation

extension String {
    func toDate(format: String = "HH:mm") -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone.current
        
        return formatter.date(from: self)
    }
}
