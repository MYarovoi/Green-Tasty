//
//  Header.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import SwiftUI

struct Header: View {    
    let title: String
    let action: () -> Void
    
    var body: some View {
        HStack {
            Spacer()
            
            Text(title)
                .foregroundStyle(Color("VibrantPrimary"))
                .font(.system(size: 17))
                .fontWeight(.semibold)
            
            Spacer()
            
            CloseButton {
                action()
            }
        }
    }
}

#Preview {
    Header(title: "Make a Reservation", action: { })
}
