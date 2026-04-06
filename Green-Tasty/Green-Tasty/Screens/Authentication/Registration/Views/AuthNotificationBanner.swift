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
    let backgroundColor: Color
    let borderColor: Color
    let showsIcon: Bool
    let actionTitle: String?
    let onAction: (() -> Void)?
    let onClose: () -> Void
    
    init(
        title: String,
        message: String,
        backgroundColor: Color = Color("GreenGreen 100"),
        borderColor: Color = Color("Green200"),
        showsIcon: Bool = true,
        actionTitle: String? = nil,
        onAction: (() -> Void)? = nil,
        onClose: @escaping () -> Void
    ) {
        self.title = title
        self.message = message
        self.backgroundColor = backgroundColor
        self.borderColor = borderColor
        self.showsIcon = showsIcon
        self.actionTitle = actionTitle
        self.onAction = onAction
        self.onClose = onClose
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: UI.contentSpacing) {
            if showsIcon {
                Image("Check-Circle")
                    .frame(width: UI.iconSize, height: UI.iconSize)
            }
            
            VStack(alignment: .leading, spacing: UI.contentSpacing) {
                Text(title)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                    .foregroundStyle(Color("NeutralNeutral 900"))
                
                Text(message)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.InputField.helperFontSize))
                    .foregroundStyle(Color("NeutralNeutral 900"))
                
                if let actionTitle, let onAction {
                    Button(actionTitle, action: onAction)
                        .font(.custom("Poppins-Regular", size: LayoutConstants.InputField.helperFontSize))
                        .foregroundStyle(borderColor)
                }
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
        .background(backgroundColor)
        .overlay(
            RoundedRectangle(cornerRadius: UI.cornerRadius)
                .stroke(borderColor, lineWidth: LayoutConstants.buttonBorderLineWidth)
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

#Preview("Login Required Banner on Screen") {
    ZStack {
        Color("NeutralNeutral 0")
            .ignoresSafeArea()
        
        VStack {
            AuthNotificationBanner(
                title: "Login required",
                message: "To book a table, please log in to your account.",
                backgroundColor: Color("Orange100"),
                borderColor: Color("Orange400"),
                showsIcon: false,
                actionTitle: "Log In",
                onAction: {},
                onClose: {}
            )
            
            Spacer()
        }
        .padding()
    }
}
