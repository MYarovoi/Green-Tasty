//
//  AppAlert.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import Foundation

struct AppAlert: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let onConfirm: (() -> Void)
}
