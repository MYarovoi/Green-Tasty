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
            forgotPasswordButton
            signInButton
            footer
        }
        .padding(.horizontal, UI.horizontalPadding)
        .padding(.vertical, UI.verticalPadding)
        .animation(.easeInOut(duration: 0.2), value: viewModel.isAccountLocked)
        .animation(.easeInOut(duration: 0.2), value: viewModel.generalErrorMessage)
        .animation(.easeInOut(duration: 0.2), value: viewModel.showsRegistrationSuccessBanner)
        .animation(.easeInOut(duration: 0.2), value: viewModel.showsPasswordResetSuccessBanner)
        .animation(.easeInOut(duration: 0.2), value: viewModel.showsEmailChangeSuccessBanner)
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
        if viewModel.showsEmailChangeSuccessBanner {
            AuthNotificationBanner(
                title: "Success",
                message: "Your email has been changed\nsuccessfully.",
                showsIcon: true,
                onClose: {
                    viewModel.dismissEmailChangeSuccessBanner()
                }
            )
            .transition(.opacity.combined(with: .move(edge: .top)))
        } else if viewModel.showsPasswordResetSuccessBanner {
            AuthNotificationBanner(
                title: "Success",
                message: "Your password has been\nsuccessfully changed.",
                showsIcon: true,
                onClose: {
                    viewModel.dismissPasswordResetSuccessBanner()
                }
            )
            .transition(.opacity.combined(with: .move(edge: .top)))
        } else if viewModel.showsRegistrationSuccessBanner {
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
           viewModel.isAccountLocked
        {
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

    private var forgotPasswordButton: some View {
        Button {
            viewModel.forgotPasswordTapped()
        } label: {
            Text("Forgot password?")
                .font(.custom("Poppins-Regular", size: UI.captionFontSize))
                .fontWeight(.semibold)
                .underline()
                .foregroundStyle(Color("Blue400"))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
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
            authManager: MockAuthManager(),
            validator: LoginValidator(),
            sessionManager: SessionManager(tokenManager: AccessTokenManager(), userManager: UserManager()),
            authCoordinator: AuthCoordinator()
        )
    )
}
