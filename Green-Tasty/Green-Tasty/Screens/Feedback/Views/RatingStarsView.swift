//
//  RatingStarsView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 30.03.2026.
//

import SwiftUI

struct RatingStarsView: View {
    private typealias UI = LayoutConstants.Feedback
    let rating: Int
    let onTap: (Int) -> Void
    
    var body: some View {
        HStack(spacing: UI.starsSpacing) {
            ForEach(1...5, id: \.self) { value in
                Button {
                    onTap(value)
                } label: {
                    Image(value <= rating ? "StarFill" : "Star")
                        .resizable()
                        .renderingMode(.original)
                        .scaledToFit()
                        .frame(width: UI.starSize, height: UI.starSize)
                }
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 20) {
        RatingStarsView(rating: 4) { _ in }
        RatingStarsView(rating: 2) { _ in }
        RatingStarsView(rating: 0) { _ in }
    }
    .padding()
}
