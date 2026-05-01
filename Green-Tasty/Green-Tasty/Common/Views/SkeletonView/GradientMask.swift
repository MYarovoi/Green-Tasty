//
//  GradientMask.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 23.04.2026.
//

import SwiftUI

struct GradientMask: View {
    let phase: CGFloat
    
    var body: some View {
        LinearGradient(
            gradient: Gradient(stops: [
                .init(color: .black, location: phase - 0.2),
                .init(color: .black.opacity(0.3), location: phase),
                .init(color: .black, location: phase + 0.2)
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}
