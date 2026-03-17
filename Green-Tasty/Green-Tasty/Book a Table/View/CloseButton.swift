//
//  CloseButton.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 13.03.2026.
//

import SwiftUI

struct CloseButton: View {
    private typealias UI = LayoutConstants
    
    let action: () -> Void
    
    var body: some View {
        Button {
            //TODO: ADD CLOSE ACTION
        } label: {
            Image(systemName: "xmark")
                .font(.custom("Poppins-Medium", size: UI.fontSize))
                .padding(10)
                .foregroundStyle(Color("VibrantPrimary"))
                .background(Color("NeutralNeutral 200"))
                .clipShape(.circle)
        }
    }
}

#Preview {
    CloseButton(action: { })
}
