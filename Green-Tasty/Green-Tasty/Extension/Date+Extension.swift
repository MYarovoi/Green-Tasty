//
//  Date.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import Foundation

extension Date {
    var toString: String {
        self.formatted(
            .dateTime
                .hour(.defaultDigits(amPM: .abbreviated))
                .minute()
                .locale(Locale(identifier: "en_US"))
        )
    }
}
