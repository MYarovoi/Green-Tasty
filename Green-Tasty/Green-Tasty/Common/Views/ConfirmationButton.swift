//
//  ConfirmationButton.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct ConfirmationButton: View {
    private typealias UI = LayoutConstants

    let title: String
    let width: CGFloat
    let action: () -> Void

    init(title: String, width: CGFloat = UI.ConfirmationButton.buttonWidth, action: @escaping () -> Void) {
        self.title = title
        self.width = width
        self.action = action
    }

    var body: some View {
        Button {
            action()
        } label: {
            Text(title)
                .font(.custom("Poppins-Regular", size: UI.fontSize))
                .fontWeight(.semibold)
                .foregroundStyle(Color("NeutralNeutral 0"))
                .frame(width: width, height: UI.buttonHeight)
                .background(
                    RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                        .foregroundStyle(Color("Green200"))
                )
        }
    }
}

#Preview {
    ConfirmationButton(title: "Find a Table",
                       action: {})
}
