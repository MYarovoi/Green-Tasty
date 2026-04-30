//
//  ForgotPasswordView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.04.2026.
//

import SwiftUI

struct ForgotPasswordView: View {
    private typealias UI = LayoutConstants.Authentication
    
    @Bindable var viewModel: ForgotPasswordViewModel
    
    var body: some View {
        ScrollView {
            content
        }
        .scrollIndicators(.hidden)
        .background(Color("NeutralNeutral 100"))
        .navigationBarBackButtonHidden(true)
    }
    
    private var content: some View {
        VStack(alignment: .leading, spacing: UI.contentSpacing) {
            header
            emailField
            requestButton
            footer
        }
        .padding(.horizontal, UI.horizontalPadding)
        .padding(.vertical, UI.verticalPadding)
        .animation(.easeInOut(duration: 0.2), value: viewModel.generalErrorMessage)
    }
    
    private var header: some View {
        HStack(spacing: UI.headerSpacing) {
            Image("GreenTastyLogo")
                .resizable()
                .scaledToFit()
                .frame(width: UI.logoSize, height: UI.logoSize)
            
            Spacer()
            
            Text("Reset Password")
                .font(.custom("Poppins-Regular", size: UI.headerTitleFontSize))
                .foregroundStyle(Color("NeutralNeutral 900"))
            
            Spacer()
            
            Color.clear
                .frame(width: UI.logoSize, height: UI.logoSize)
        }
    }
    
    private var emailField: some View {
        ValidatedTextField(
            title: "Email",
            placeholder: "Enter your email",
            text: $viewModel.email,
            helperText: "e.g. username@domain.com",
            errorText: viewModel.emailError,
            keyboardType: .emailAddress
        )
        .onChange(of: viewModel.email) { _, _ in
            viewModel.clearServerErrorIfNeeded()
        }
    }
    
    private var requestButton: some View {
        ConfirmationButton(title: viewModel.isLoading ? "Loading..." : "Request Reset Code") {
            viewModel.sendResetCodeTapped()
        }
        .disabled(viewModel.isLoading)
        .padding(.top, UI.buttonTopPadding)
    }
    
    private var footer: some View {
        HStack(spacing: UI.accountRowSpacing) {
            Text("Don't have an account?")
                .foregroundStyle(Color("NeutralNeutral 900"))
            
            Button("Create an Account") {
                viewModel.createAccountTapped()
            }
            .foregroundStyle(Color("Blue400"))
        }
        .font(.custom("Poppins-Regular", size: UI.captionFontSize))
    }
}

#Preview {
    ForgotPasswordView(
        viewModel: ForgotPasswordViewModel(
            authManager: MockAuthManager(),
            validator: LoginValidator(),
            authCoordinator: AuthCoordinator()
        )
    )
}
