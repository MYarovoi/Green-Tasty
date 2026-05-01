//
//  PasswordResetEmailSentView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.04.2026.
//

import SwiftUI

struct PasswordResetEmailSentView: View {
    private typealias UI = LayoutConstants.Authentication
    
    @State var viewModel: PasswordResetEmailSentViewModel
    
    var body: some View {
        VStack {
            Spacer()
            
            content
            
            Spacer()
        }
        .padding(.horizontal, UI.horizontalPadding)
        .background(Color("NeutralNeutral 100"))
        .navigationBarBackButtonHidden(true)
        .task {
            await viewModel.onAppear()
        }
    }
    
    private var content: some View {
        VStack(spacing: UI.contentSpacing) {
            Image("PasswordResetEmailSent")
                .resizable()
                .scaledToFit()
                .frame(width: UI.passwordResetEmailImageSize, height: UI.passwordResetEmailImageSize)
            
            Text("Email Sent")
                .font(.custom("Poppins-Regular", size: LayoutConstants.bigFontSize))
                .fontWeight(.semibold)
                .foregroundStyle(Color("NeutralNeutral 900"))
            
            Text("The verification code and instructions have been\nsent to your e-mail.")
                .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                .foregroundStyle(Color("NeutralNeutral 900"))
                .multilineTextAlignment(.center)
        }
    }
}

#Preview {
    PasswordResetEmailSentView(
        viewModel: PasswordResetEmailSentViewModel(
            email: "username@domain.com",
            authCoordinator: AuthCoordinator()
        )
    )
}
