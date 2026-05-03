//
//  AnimatedMask.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 23.04.2026.
//

import SwiftUI

struct AnimatedMask: AnimatableModifier {
    var phase: CGFloat
    
    var animatableData: CGFloat {
        get { phase }
        set { phase = newValue }
    }
    
    func body(content: Content) -> some View {
        content
            .mask(
                GradientMask(phase: phase)
                    .scaleEffect(3)
            )
    }
}
