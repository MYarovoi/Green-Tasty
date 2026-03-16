//
//  LoginView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import SwiftUI

struct LoginView: View {
    @State var viewModel: LoginViewModel
    
    var body: some View {
        ScrollView {
            content
        }
        .background(Color("NeutralNeutral 100"))
        .navigationBarBackButtonHidden(true)
    }
    
    private var content: some View {
        VStack(alignment: .leading, spacing: LayoutConstants.Authentication.contentSpacing) {
            header
            lockedBanner
            emailField
            passwordField
            signInButton
            footer
        }
        .padding(.horizontal, LayoutConstants.Authentication.horizontalPadding)
        .padding(.vertical, LayoutConstants.Authentication.verticalPadding)
        .animation(.easeInOut(duration: 0.2), value: viewModel.isAccountLocked)
        .animation(.easeInOut(duration: 0.2), value: viewModel.generalErrorMessage)
    }
    
    private var header: some View {
        HStack(spacing: LayoutConstants.Authentication.headerSpacing) {
            Image("GreenTastyLogo")
                .resizable()
                .scaledToFit()
                .frame(
                    width: LayoutConstants.Authentication.logoSize,
                    height: LayoutConstants.Authentication.logoSize
                )
            
            Spacer()
            
            Text("Sign In")
                .font(.custom("Poppins-Regular", size: LayoutConstants.Authentication.headerTitleFontSize))
            
            Spacer()
            
            Color.clear
                .frame(
                    width: LayoutConstants.Authentication.logoSize,
                    height: LayoutConstants.Authentication.logoSize
                )
        }
    }
    
    @ViewBuilder
    private var lockedBanner: some View {
        if let generalErrorMessage = viewModel.generalErrorMessage,
           viewModel.isAccountLocked {
            lockedAccountBanner(text: generalErrorMessage)
                .transition(.opacity.combined(with: .move(edge: .top)))
        }
    }
    
    private var emailField: some View {
        ValidatedTextField(
            title: "Email",
            placeholder: "Enter your Email",
            text: $viewModel.email,
            helperText: "e.g. username@domain.com",
            errorText: viewModel.emailError,
            keyboardType: .emailAddress
        )
        .onChange(of: viewModel.email) { _, _ in
            viewModel.clearServerErrorIfNeeded()
        }
    }
    
    private var passwordField: some View {
        PasswordField(
            title: "Password",
            placeholder: "Enter your Password",
            text: $viewModel.password,
            isSecure: $viewModel.isPasswordHidden,
            isError: viewModel.passwordError != nil,
            errorText: viewModel.passwordError,
            showsErrorBullet: false,
            textContentType: .password
        )
        .onChange(of: viewModel.password) { _, _ in
            viewModel.clearServerErrorIfNeeded()
        }
    }
    
    private var signInButton: some View {
        ConfirmationButton(title: "Sign In") {
            viewModel.signInTapped()
        }
        .padding(.top, LayoutConstants.Authentication.buttonTopPadding)
    }
    
    private var footer: some View {
        HStack(spacing: LayoutConstants.Authentication.accountRowSpacing) {
            Text("Don't have an account?")
                .foregroundStyle(Color("NeutralNeutral 900"))
            
            Button("Create an Account") {
                viewModel.createAccountTapped()
            }
            .foregroundStyle(Color("Blue400"))
        }
        .font(.custom("Poppins-Regular", size: LayoutConstants.Authentication.captionFontSize))
    }
    
    private func lockedAccountBanner(text: String) -> some View {
        Text(text)
            .font(.custom("Poppins-Regular", size: LayoutConstants.Authentication.captionFontSize))
            .foregroundStyle(Color("Red400"))
            .padding(LayoutConstants.Authentication.bannerPadding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color("Red100"))
            .cornerRadius(LayoutConstants.buttonCornerRadius)
    }
}

#Preview {
    LoginView(
        viewModel: LoginViewModel(
            authManager: MOCK_AuthManager(),
            validator: LoginValidator(),
            sessionManager: SessionManager(
                tokenStorage: TokenStorage(service: "preview-login")
            )
        )
    )
}
