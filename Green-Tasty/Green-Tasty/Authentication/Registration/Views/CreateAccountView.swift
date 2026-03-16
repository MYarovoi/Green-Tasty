//
//  CreateAccountView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 10.03.2026.
//

import SwiftUI

struct CreateAccountView: View {
    @State var viewModel: CreateAccountViewModel
    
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
            firstNameField
            lastNameField
            emailField
            passwordField
            confirmPasswordField
            createAccountButton
            footer
        }
        .padding(.horizontal, LayoutConstants.Authentication.horizontalPadding)
        .padding(.vertical, LayoutConstants.Authentication.verticalPadding)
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
            
            Text("Create an Account")
                .font(.custom("Poppins-Regular", size: LayoutConstants.Authentication.headerTitleFontSize))
            
            Spacer()
            
            Color.clear
                .frame(
                    width: LayoutConstants.Authentication.logoSize,
                    height: LayoutConstants.Authentication.logoSize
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
            textContentType: .none
        )
    }
    
    private var createAccountButton: some View {
        ConfirmationButton(title: "Create an Account") {
            viewModel.createAccountTapped()
        }
        .padding(.top, LayoutConstants.Authentication.buttonTopPadding)
    }
    
    private var footer: some View {
        HStack(spacing: LayoutConstants.Authentication.accountRowSpacing) {
            Text("Already have an account?")
                .foregroundStyle(Color("NeutralNeutral 900"))
            
            Button("Login") {
                viewModel.loginTapped()
            }
            .foregroundStyle(Color("Blue400"))
            
            Text("instead")
                .foregroundStyle(Color("NeutralNeutral 900"))
        }
        .font(.custom("Poppins-Regular", size: LayoutConstants.Authentication.captionFontSize))
    }
}

#Preview {
    CreateAccountView(viewModel: CreateAccountViewModel(authManager: MOCK_AuthManager(), validator: RegistrationValidator()))
}

