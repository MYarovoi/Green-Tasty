//
//  FailScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 01.04.2026.
//

import SwiftUI

enum FailScreenImage: String {
    case dish = "FailScreenDish"
    case location = "FailScreenLocation"
}

struct FailScreen: View {
    private typealias UI = LayoutConstants
    
    let image: FailScreenImage
    
    var body: some View {
        VStack(spacing: 0) {
            Text("Opps, something went wrong")
                .font(.custom("Poppins-Medium", size: UI.bigFontSize))
                .padding(.bottom)
            
            Image(image.rawValue)
                .resizable()
                .frame(width: image == .dish ? UI.FailScreen.smallWidth : UI.FailScreen.bigWidth, height: UI.FailScreen.height)
                .scaledToFit()
                
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.neutralNeutral100)
    }
}

#Preview {
    FailScreen(image: .location)
}
