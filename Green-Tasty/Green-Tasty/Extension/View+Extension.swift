//
//  View+Extension.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 23.04.2026.
//

import SwiftUI

public extension View {
    @ViewBuilder
    func skeleton<S: Shape>(_ shape: S? = nil as Rectangle?, isLoading: Bool) -> some View {
        if isLoading {
            let skeletonColor = Color.gray.opacity(0.3)

            let skeletonShape = if let shape {
                AnyShape(shape)
            } else {
                AnyShape(RoundedRectangle(cornerRadius: 8))
            }

            opacity(0)
                .overlay(skeletonShape.fill(skeletonColor))
                .shimmering()
        } else {
            self
        }
    }

    func shimmering() -> some View {
        modifier(ShimmeringModifier())
    }
}
