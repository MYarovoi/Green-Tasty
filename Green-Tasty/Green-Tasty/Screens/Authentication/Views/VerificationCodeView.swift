//
//  VerificationCodeView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 23.03.2026.
//

import SwiftUI

struct VerificationCodeView: View {
    private typealias UI = LayoutConstants.Authentication

    @State var viewModel: VerificationCodeViewModel

    var body: some View {
        ScrollView {
            content
        }
        .scrollIndicators(.hidden)
        .background(Color("NeutralNeutral 100"))
        .navigationBarBackButtonHidden(true)
        .onAppear {
            viewModel.onAppear()
        }
        .onDisappear {
            viewModel.onDisappear()
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: UI.contentSpacing) {
            header
            descriptionText
            codeField
            resendSection
            continueButton
            
            if viewModel.showsFooter {
                footer
            }
        }
        .padding(.horizontal, UI.horizontalPadding)
        .padding(.vertical, UI.verticalPadding)
        .animation(.easeInOut(duration: 0.2), value: viewModel.isCodeExpired)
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

            Text("Enter Verification Code")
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

    private var descriptionText: some View {
        Text(viewModel.descriptionText)
            .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
            .foregroundStyle(Color("NeutralNeutral 900"))
    }

    private var codeField: some View {
        ValidatedTextField(
            title: "Verification Code",
            placeholder: "Enter verification code",
            text: $viewModel.code,
            helperText: "",
            errorText: viewModel.codeError
        )
        .onChange(of: viewModel.code) { _, _ in
            viewModel.clearErrorIfNeeded()
        }
    }

    @ViewBuilder
    private var resendSection: some View {
        if viewModel.canResend {
            HStack(spacing: UI.accountRowSpacing) {
                Text("Not received yet?")
                    .foregroundStyle(Color("NeutralNeutral 900"))

                Button("Resend") {
                    viewModel.resendTapped()
                }
                .foregroundStyle(Color("Blue400"))
            }
            .font(.custom("Poppins-Regular", size: UI.captionFontSize))
        } else {
            Text(viewModel.resendText)
                .font(.custom("Poppins-Regular", size: UI.captionFontSize))
                .foregroundStyle(Color("NeutralNeutral 400"))
        }
    }

    private var continueButton: some View {
        ConfirmationButton(title: "Continue") {
            viewModel.continueTapped()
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
        }
        .font(.custom("Poppins-Regular", size: UI.captionFontSize))
    }
}

#Preview("Default") {
    VerificationCodeView(
        viewModel: VerificationCodeViewModel(
            context: VerificationContext(email: "username@domain.com"),
            authManager: MockAuthManager(),
            authCoordinator: AuthCoordinator()
        )
    )
}

#Preview("Expired") {
    let viewModel = VerificationCodeViewModel(
        context: VerificationContext(email: "username@domain.com"),
        authManager: MockAuthManager(),
        authCoordinator: AuthCoordinator()
    )
    viewModel.code = "5LFrgbT6dP89"
    viewModel.showValidation = true
    viewModel.generalErrorMessage = "The verification code has expired"
    viewModel.isCodeExpired = true

    return VerificationCodeView(viewModel: viewModel)
}
