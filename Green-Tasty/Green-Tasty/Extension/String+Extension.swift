//
//  String.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import Foundation

extension String {
    func toDate() -> Date? {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        
        formatter.dateFormat = "HH:mm"
        if let date = formatter.date(from: self) {
            return date
        }
        
        formatter.dateFormat = "h:mm a"
        if let date = formatter.date(from: self) {
            return date
        }
        
        formatter.dateFormat = "h:mm A"
        return formatter.date(from: self)
    }

    func toReservationDisplayDate() -> String? {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")

        guard let date = inputFormatter.date(from: self) else {
            return nil
        }

        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "MMM d, yyyy"
        outputFormatter.locale = Locale(identifier: "en_US_POSIX")

        return outputFormatter.string(from: date)
    }

    func toReservationDisplayTime() -> String {
        guard let date = self.toDate() else { return self }

        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        formatter.locale = Locale(identifier: "en_US_POSIX")

        return formatter.string(from: date).lowercased()
    }
}
