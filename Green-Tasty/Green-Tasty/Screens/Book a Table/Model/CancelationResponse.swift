//
//  CancelationResponse.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 21.03.2026.
//

import Foundation

struct CancelationResponse: Decodable {
    let message: String
    let data: CancelationResponseData
    let errors: [String: String]?
}

struct CancelationResponseData: Decodable {
    let reservationId: String
    let status: String
}
