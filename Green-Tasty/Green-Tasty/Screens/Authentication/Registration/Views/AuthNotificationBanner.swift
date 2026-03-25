//
//  AuthNotificationBanner.swift
//  Green-Tasty
//
//  Created by Софія Шаламай on 23.03.2026.
//

import SwiftUI

struct AuthNotificationBanner: View {
    private typealias UI = LayoutConstants.Banner
    
    let title: String
    let message: String
    let onClose: () -> Void
    
    var body: some View {
        HStack(alignment: .top, spacing: UI.contentSpacing) {
            Image("Check-Circle")
                .frame(width: UI.iconSize, height: UI.iconSize)
            
            VStack(alignment: .leading, spacing: UI.contentSpacing) {
                Text(title)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                    .foregroundStyle(Color("NeutralNeutral 900"))
                
                Text(message)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.InputField.helperFontSize))
                    .foregroundStyle(Color("NeutralNeutral 900"))
            }
            
            Spacer()
            
            Button(action: onClose) {
                Image(systemName: "xmark")
                    .foregroundStyle(Color("NeutralNeutral 900"))
                    .frame(width: UI.closeIconSize, height: UI.closeIconSize)
            }
        }
        .padding(LayoutConstants.Authentication.bannerPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color("GreenGreen 100"))
        .overlay(
            RoundedRectangle(cornerRadius: UI.cornerRadius)
                .stroke(Color("Green200"), lineWidth: LayoutConstants.buttonBorderLineWidth)
            )
        .cornerRadius(UI.cornerRadius)
    }
}

#Preview {
    AuthNotificationBanner(
        title: "Success",
        message: "Your account has been created successfully. Please sign in with your details.",
        onClose: {}
    )
}
