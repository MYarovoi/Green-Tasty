//
//  CreateAccountView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 10.03.2026.
//

import SwiftUI

struct CreateAccountView: View {
    @StateObject var viewModel = CreateAccountViewModel()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                header
                
                ValidatedTextField(
                    title: "First Name",
                    placeholder: "Enter your First Name",
                    text: $viewModel.firstName,
                    helperText: "e.g. Jonson",
                    errorText: viewModel.firstNameError
                )
                
                ValidatedTextField(
                    title: "Last Name",
                    placeholder: "Enter your Last Name",
                    text: $viewModel.lastName,
                    helperText: "e.g. Jonson",
                    errorText: viewModel.lastNameError
                )
                
                ValidatedTextField(
                    title: "Email",
                    placeholder: "Enter your Email",
                    text: $viewModel.email,
                    helperText: "e.g. username@domain.com",
                    errorText: viewModel.emailError,
                    keyboardType: .emailAddress
                )
                
                PasswordField(
                    title: "Password",
                    placeholder: "Enter your Password",
                    text: $viewModel.password,
                    isSecure: $viewModel.isPasswordHidden,
                    isError: viewModel.passwordErrorState,
                    strengthText: viewModel.passwordStrengthText,
                    rules: viewModel.passwordRules,
                    showValidation: viewModel.showValidation || !viewModel.password.isEmpty,
                    showsErrorBullet: true
                )
                
                PasswordField(
                    title: "Confirm Password",
                    placeholder: "Confirm Password",
                    text: $viewModel.confirmPassword,
                    isSecure: $viewModel.isConfirmPasswordHidden,
                    isError: viewModel.confirmPasswordError != nil,
                    hintText: viewModel.confirmPasswordHintText,
                    hintColor: viewModel.confirmPasswordHintColor,
                    showsErrorBullet: true
                )
                
                Button {
                    viewModel.createAccountTapped()
                } label: {
                    Text("Create an Account")
                        .font(.custom("Poppins-Regular", size: 16))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.green)
                        .cornerRadius(10)
                }
                .padding(.top, 8)
                
                HStack(spacing: 4) {
                    Text("Already have an account?")
                        .foregroundColor(.gray)
                    
                    Button("Login") {
                        viewModel.loginTapped()
                    }
                    .foregroundColor(.blue)
                    
                    Text("instead")
                        .foregroundColor(.gray)
                }
                .font(.custom("Poppins-Regular", size: 12))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 20)
        }
        .background(Color.white)
        .navigationBarBackButtonHidden(true)
    }
    
    private var header: some View {
        HStack(spacing: 12) {
            Image("GreenTastyLogo")
                .resizable()
                .scaledToFit()
                .frame(width: 48, height: 48)
            
            Spacer()
            
            Text("Create an Account")
                .font(.custom("Poppins-Regular", size: 20))
            
            Spacer()
            
            Color.clear
                .frame(width: 48, height: 48)
        }
    }
}

#Preview {
    CreateAccountView()
}

