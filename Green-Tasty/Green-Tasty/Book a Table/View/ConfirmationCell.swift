//
//  ConfirmationCell.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import SwiftUI

struct ConfirmationCell: View {
    private typealias UI = LayoutConstants
    
    let imageName: String
    let title: String
    
    var body: some View {
        HStack {
            Image(imageName)
            
            Text(title)
                .font(.custom("Poppins-Medium", size: UI.fontSize))
            
            Spacer()
        }
    }
}

#Preview {
    ConfirmationCell(imageName: "Table", title: "Table #1 ")
}
