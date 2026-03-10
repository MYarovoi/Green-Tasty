//
//  GuestsPickerButton.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct GuestsPickerButton: View {
    let image: String
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            VStack {
                Image(systemName: image)
                    .frame(width: 24, height: 24)
                    .foregroundStyle(Color("Green200"))
            }
            .frame(width: 40, height: 32)
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color("Green200"), lineWidth: 1)
            }
        }

    }
}

#Preview {
    GuestsPickerButton(image: "plus",
                       action: { })
}
