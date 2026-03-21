//
//  ReservationParametrs.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 18.03.2026.
//

import Foundation

struct ReservationParameters: Hashable, Codable {
    let table: TableAvailability
    let date: String
    let guestsNumber: Int
    let timeFrom: String
    
    var timeTo: String {
        guard let date = timeFrom.toDate() else {
            return ""
        }
        
        let endDate = date.addingTimeInterval(90 * 60)
        return endDate.toString
    }
    
    // MARK: - Formatted Properties
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.timeZone = TimeZone.current
        
        guard let date = formatter.date(from: date) else {
            return date
        }
        
        let displayFormatter = DateFormatter()
        displayFormatter.dateStyle = .long
        displayFormatter.timeZone = TimeZone.current
        displayFormatter.locale = Locale(identifier: "en_US")
        
        return displayFormatter.string(from: date)
    }
    
    var formattedTimeFrom: String {
        guard let date = timeFrom.toDate() else { return "" }
        return date.toString
    }
    
    var bookingInterval: String {
        guard let startTime = timeFrom.toDate() else {
            return ""
        }
        
        let endTime = Calendar.current.date(byAdding: .minute, value: 90, to: startTime) ?? startTime
        
        return "\(startTime.toString) - \(endTime.toString)"
    }
}
