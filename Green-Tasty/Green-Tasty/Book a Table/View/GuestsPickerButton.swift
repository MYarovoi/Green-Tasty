//
//  GuestsPickerButton.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct GuestsPickerButton: View {
    private typealias UI = LayoutConstants
    
    let image: String
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            VStack {
                Image(systemName: image)
                    .frame(width: UI.cellImageSize, height: UI.cellImageSize)
                    .foregroundStyle(Color("Green200"))
            }
            .frame(width: UI.GuestsPickerButton.frameWidth, height: UI.GuestsPickerButton.frameHeight)
            .overlay {
                RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                    .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
            }
        }
    }
}

#Preview {
    GuestsPickerButton(image: "plus",
                       action: { })
}
