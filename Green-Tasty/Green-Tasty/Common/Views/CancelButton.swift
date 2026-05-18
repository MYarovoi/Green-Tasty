//
//  CancelButton.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import SwiftUI

struct CancelButton: View {
    private typealias UI = LayoutConstants

    let title: String
    let action: () -> Void

    var body: some View {
        Button {
            action()
        } label: {
            Text(title)
                .font(.custom("Poppins-Regular", size: UI.fontSize))
                .fontWeight(.semibold)
                .foregroundStyle(Color("Green200"))
                .frame(width: UI.ConfirmationButton.buttonWidth, height: UI.buttonHeight)
                .overlay(
                    RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                        .stroke(Color("Green200"), lineWidth: 1)
                )
        }
    }
}

#Preview {
    CancelButton(title: "Cancel Reservation", action: {})
}
