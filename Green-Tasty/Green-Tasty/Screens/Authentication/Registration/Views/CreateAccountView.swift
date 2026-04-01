//
//  CreateAccountView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 10.03.2026.
//

import SwiftUI

struct CreateAccountView: View {
    private typealias UI = LayoutConstants.Authentication
    
    @State var viewModel: CreateAccountViewModel
    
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
            firstNameField
            lastNameField
            emailField
            passwordField
            confirmPasswordField
            captchaBlock
            reloadCaptchaButton
            securityTextField
            createAccountButton
            footer
        }
        .padding(.horizontal, UI.horizontalPadding)
        .padding(.vertical, UI.verticalPadding)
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
            
            Text("Create an Account")
                .font(.custom("Poppins-Regular", size: UI.headerTitleFontSize))
            
            Spacer()
            
            Color.clear
                .frame(
                    width: UI.logoSize,
                    height: UI.logoSize
                )
        }
    }
    
    private var firstNameField: some View {
        ValidatedTextField(
            title: "First Name",
            placeholder: "Enter your First Name",
            text: $viewModel.firstName,
            helperText: "e.g. Jonson",
            errorText: viewModel.firstNameError
        )
    }
    
    private var lastNameField: some View {
        ValidatedTextField(
            title: "Last Name",
            placeholder: "Enter your Last Name",
            text: $viewModel.lastName,
            helperText: "e.g. Jonson",
            errorText: viewModel.lastNameError
        )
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
            viewModel.clearEmailServerErrorIfNeeded()
        }
    }
    
    private var passwordField: some View {
        PasswordField(
            title: "Password",
            placeholder: "Enter your Password",
            text: $viewModel.password,
            isSecure: $viewModel.isPasswordHidden,
            isError: viewModel.passwordErrorState,
            strengthText: viewModel.passwordStrengthText,
            rules: viewModel.passwordRules,
            showValidation: viewModel.showValidation || !viewModel.password.isEmpty,
            showsErrorBullet: true,
            textContentType: .newPassword
        )
    }
    
    private var confirmPasswordField: some View {
        PasswordField(
            title: "Confirm Password",
            placeholder: "Confirm Password",
            text: $viewModel.confirmPassword,
            isSecure: $viewModel.isConfirmPasswordHidden,
            isError: viewModel.confirmPasswordError != nil,
            hintText: viewModel.confirmPasswordHintText,
            hintColor: viewModel.confirmPasswordHintColor,
            showsErrorBullet: true,
            textContentType: .oneTimeCode
        )
    }
    
    private var captchaBlock: some View {
        CaptchaView(text: viewModel.captchaText)
    }
    
    private var reloadCaptchaButton: some View {
        Button("Reload Captcha") {
            viewModel.reloadCaptcha()
        }
        .font(.custom("Poppins-Regular", size: UI.captionFontSize))
        .foregroundStyle(Color("Blue400"))
    }
    
    private var securityTextField: some View {
        ValidatedTextField(
            title: "Security Text",
            placeholder: "Enter the Text from the Picture",
            text: $viewModel.securityText,
            helperText: "",
            errorText: viewModel.securityTextError
        )
        .onChange(of: viewModel.securityText) { _, _ in
            viewModel.clearCaptchaErrorIfNeeded()
        }
    }
    
    private var createAccountButton: some View {
        ConfirmationButton(title: "Create an Account") {
            viewModel.createAccountTapped()
        }
        .padding(.top, UI.buttonTopPadding)
    }
    
    private var footer: some View {
        HStack(spacing: UI.accountRowSpacing) {
            Text("Already have an account?")
                .foregroundStyle(Color("NeutralNeutral 900"))
            
            Button("Login") {
                viewModel.loginTapped()
            }
            .foregroundStyle(Color("Blue400"))
            
            Text("instead")
                .foregroundStyle(Color("NeutralNeutral 900"))
        }
        .font(.custom("Poppins-Regular", size: UI.captionFontSize))
    }
}

#Preview {
    CreateAccountView(
        viewModel: CreateAccountViewModel(
            authManager: MOCK_AuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: AuthCoordinator()
        )
    )
}

