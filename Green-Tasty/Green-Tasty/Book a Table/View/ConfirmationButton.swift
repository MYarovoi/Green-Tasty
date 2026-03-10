//
//  ConfirmationButton.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct ConfirmationButton: View {
    private typealias UI = LayoutConstants.ConfirmationButton
    
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            Text(title)
                .font(.custom("Poppins-Regular", size: UI.fontSize))
                .fontWeight(.semibold)
                .foregroundStyle(Color("NeutralNeutral 0"))
                .frame(width: UI.buttonWidth,height: UI.buttonHeight)
                .background(
                    RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                        .foregroundStyle(Color("Green200"))
                )
        }

    }
}

#Preview {
    ConfirmationButton(title: "Find a Table",
                       action: { })
}
