//
//  LoginView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import SwiftUI

struct LoginView: View {
    private typealias UI = LayoutConstants.Authentication
    
    @Bindable var viewModel: LoginViewModel
    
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
            successBanner
            lockedBanner
            emailField
            passwordField
            signInButton
            footer
        }
        .padding(.horizontal, UI.horizontalPadding)
        .padding(.vertical, UI.verticalPadding)
        .animation(.easeInOut(duration: 0.2), value: viewModel.isAccountLocked)
        .animation(.easeInOut(duration: 0.2), value: viewModel.generalErrorMessage)
        .animation(.easeInOut(duration: 0.2), value: viewModel.showsRegistrationSuccessBanner)
    }
    
    private var header: some View {
        HStack(spacing: UI.headerSpacing) {
            Image("GreenTastyLogo")
                .resizable()
                .scaledToFit()
                .frame(
                    width: UI.logoSize,
                    height: UI.logoSize
                )
            
            Spacer()
            
            Text("Sign In")
                .font(.custom("Poppins-Regular", size: UI.headerTitleFontSize))
            
            Spacer()
            
            Color.clear
                .frame(
                    width: UI.logoSize,
                    height: UI.logoSize
                )
        }
    }
    
    @ViewBuilder
    private var successBanner: some View {
        if viewModel.showsRegistrationSuccessBanner {
            AuthNotificationBanner(
                title: "Success",
                message: "Your account has been created successfully.\nPlease sign in with your details.",
                showsIcon: true,
                onClose: {
                    viewModel.dismissRegistrationSuccessBanner()
                }
            )
            .transition(.opacity.combined(with: .move(edge: .top)))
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
    
    private func lockedAccountBanner(text: String) -> some View {
        Text(text)
            .font(.custom("Poppins-Regular", size: UI.captionFontSize))
            .foregroundStyle(Color("Red400"))
            .padding(UI.bannerPadding)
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
            sessionManager: SessionManager(tokenManager: AccessTokenManager(), userManager: UserManager()),
            authCoordinator: AuthCoordinator()
        )
    )
}
