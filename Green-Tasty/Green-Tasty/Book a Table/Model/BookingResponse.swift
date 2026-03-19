//
//  BookingResponse.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import Foundation

struct BookingResponse: Codable, Hashable, Identifiable {
    let id: String
    let status: String
    let locationAddress: String
    let date: String
    let timeSlot: String
    let preOrder: String
    let guestsNumber: String
    let feedbackId: String
}
