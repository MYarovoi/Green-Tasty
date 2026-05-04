//
//  ShimmeringModifier.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 23.04.2026.
//

import SwiftUI

public struct ShimmeringModifier: ViewModifier {
    @State private var phase: CGFloat = 0

    public func body(content: Content) -> some View {
        content
            .modifier(AnimatedMask(phase: phase))
            .onAppear {
                withAnimation(
                    .linear(duration: 2)
                        .repeatForever(autoreverses: false)
                ) {
                    phase = 1
                }
            }
    }
}
