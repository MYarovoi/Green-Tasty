//
//  TimeSlot.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 23.03.2026.
//

import Foundation

struct TimeSlot: Identifiable, Hashable {
    let id: UUID = UUID()
    let startTime: String
    let endTime: String
    
    init(startTime: String, endTime: String) {
        self.startTime = startTime
        self.endTime = endTime
    }
}
