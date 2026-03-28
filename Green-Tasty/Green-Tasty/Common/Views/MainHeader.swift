//
//  MainHeader.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import SwiftUI

struct MainHeader: View {
    private typealias UI = LayoutConstants
    
    let title: String
    
    var body: some View {
        HStack {
            Text(title)
                .foregroundStyle(Color("Green200"))
                .font(.custom("Poppins-Medium", size: UI.titleFontSize))
            
            Spacer()
        }
    }
}

#Preview {
    MainHeader(title: "Book a Table")
}
