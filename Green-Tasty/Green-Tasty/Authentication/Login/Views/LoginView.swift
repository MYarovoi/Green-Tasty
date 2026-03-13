//
//  LoginView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import SwiftUI

struct LoginView: View {
    @StateObject var viewModel: LoginViewModel
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                header
                
                if let generalErrorMessage = viewModel.generalErrorMessage,
                   viewModel.isAccountLocked {
                    lockedAccountBanner(text: generalErrorMessage)
                }
                
                ValidatedTextField(
                    title: "Email",
                    placeholder: "Enter your Email",
                    text: $viewModel.email,
                    helperText: "e.g. username@domain.com",
                    errorText: viewModel.emailError,
                    keyboardType: .emailAddress
                )
                .onChange(of: viewModel.email) { _ in
                    viewModel.clearServerErrorIfNeeded()
                }
                
                PasswordField(
                    title: "Password",
                    placeholder: "Enter your Password",
                    text: $viewModel.password,
                    isSecure: $viewModel.isPasswordHidden,
                    isError: viewModel.passwordError != nil,
                    errorText: viewModel.passwordError,
                    showsErrorBullet: false
                )
                .onChange(of: viewModel.password) {
                    viewModel.clearServerErrorIfNeeded()
                }
                
                Button {
                    viewModel.signInTapped()
                } label: {
                    Text("Sign In")
                        .font(.custom("Poppins-Regular", size: 16))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.green)
                        .cornerRadius(10)
                }
                .padding(.top, 8)
                
                HStack(spacing: 4) {
                    Text("Don't have an account?")
                        .foregroundColor(.gray)
                    
                    Button("Create an Account") {
                        viewModel.createAccountTapped()
                    }
                    .foregroundColor(.blue)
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
            
            Text("Sign In")
                .font(.custom("Poppins-Regular", size: 20))
            
            Spacer()
            
            Color.clear
                .frame(width: 48, height: 48)
        }
    }
    
    private func lockedAccountBanner(text: String) -> some View {
        Text(text)
            .font(.custom("Poppins-Regular", size: 12))
            .foregroundColor(.red)
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.red.opacity(0.08))
            .cornerRadius(8)
    }
}

#Preview {
    LoginView(viewModel: LoginViewModel())
}
