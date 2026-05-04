//
//  ResetPasswordView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 29.04.2026.
//

import SwiftUI

struct ResetPasswordView: View {
    private typealias UI = LayoutConstants.Authentication

    @Bindable var viewModel: ResetPasswordViewModel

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
            errorBanner
            newPasswordField
            confirmPasswordField
            resetButton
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
                .frame(
                    width: UI.logoSize,
                    height: UI.logoSize
                )

            Spacer()

            Text("Reset Password")
                .font(.custom("Poppins-Regular", size: UI.headerTitleFontSize))
                .foregroundStyle(Color("NeutralNeutral 900"))

            Spacer()

            Color.clear
                .frame(
                    width: UI.logoSize,
                    height: UI.logoSize
                )
        }
    }

    @ViewBuilder
    private var errorBanner: some View {
        if let generalErrorMessage = viewModel.generalErrorMessage,
           !generalErrorMessage.isEmpty
        {
            Text(generalErrorMessage)
                .font(.custom("Poppins-Regular", size: UI.captionFontSize))
                .foregroundStyle(Color("Red400"))
                .padding(UI.bannerPadding)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color("Red100"))
                .cornerRadius(LayoutConstants.buttonCornerRadius)
        }
    }

    private var confirmPasswordHintColor: Color {
        switch viewModel.confirmPasswordHintState {
        case .neutral:
            return Color("NeutralNeutral 400")
        case .valid:
            return Color("Green200")
        case .invalid:
            return Color("Red400")
        }
    }

    private var newPasswordField: some View {
        PasswordField(
            title: "New Password",
            placeholder: "Enter your Password",
            text: $viewModel.newPassword,
            isSecure: $viewModel.isPasswordHidden,
            isError: viewModel.passwordErrorState,
            strengthText: viewModel.passwordStrengthText,
            rules: viewModel.passwordRules,
            showValidation: viewModel.showValidation || !viewModel.newPassword.isEmpty,
            showsErrorBullet: true,
            textContentType: .newPassword
        )
        .onChange(of: viewModel.newPassword) { _, _ in
            viewModel.clearServerErrorIfNeeded()
        }
    }

    private var confirmPasswordField: some View {
        PasswordField(
            title: "Confirm Password",
            placeholder: "Confirm Password",
            text: $viewModel.confirmPassword,
            isSecure: $viewModel.isConfirmPasswordHidden,
            isError: viewModel.confirmPasswordError != nil,
            errorText: viewModel.confirmPasswordError,
            hintText: viewModel.confirmPasswordError == nil ? viewModel.confirmPasswordHintText : nil,
            hintColor: viewModel.confirmPasswordError == nil ? confirmPasswordHintColor : nil,
            showsErrorBullet: true,
            textContentType: .newPassword
        )
        .onChange(of: viewModel.confirmPassword) { _, _ in
            viewModel.clearServerErrorIfNeeded()
        }
    }

    private var resetButton: some View {
        ConfirmationButton(
            title: viewModel.isLoading ? "Loading..." : "Reset Password"
        ) {
            viewModel.resetPasswordTapped()
        }
        .disabled(viewModel.isLoading)
        .padding(.top, UI.buttonTopPadding)
    }
}

#Preview {
    ResetPasswordView(
        viewModel: ResetPasswordViewModel(
            email: "username@domain.com",
            code: "123456",
            authManager: MockAuthManager(),
            validator: RegistrationValidator(),
            authCoordinator: AuthCoordinator()
        )
    )
}
