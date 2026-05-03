//
//  View+Extension.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 23.04.2026.
//

import SwiftUI

public extension View {
    @ViewBuilder
    func skeleton<S>(_ shape: S? = nil as Rectangle?, isLoading: Bool) -> some View where S: Shape {
        if isLoading {
            let skeletonColor = Color.gray.opacity(0.3)
            
            let skeletonShape: AnyShape = if let shape {
                AnyShape(shape)
            } else {
                AnyShape(RoundedRectangle(cornerRadius: 8))
            }
            
            self.opacity(0)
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
