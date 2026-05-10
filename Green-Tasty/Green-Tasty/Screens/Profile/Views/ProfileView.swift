//
//  ProfileView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 19.03.2026.
//

import PhotosUI
import SwiftUI
import UniformTypeIdentifiers

struct ProfileView: View {
    private typealias UI = LayoutConstants.Profile

    @State var viewModel: ProfileViewModel
    @State private var selectedPhotoItem: PhotosPickerItem?

    private var confirmPasswordHintColor: Color {
        if viewModel.confirmNewPassword.isEmpty && !viewModel.showPasswordValidation {
            return Color("NeutralNeutral 400")
        }

        return viewModel.confirmNewPassword == viewModel.newPassword ? Color("Green200") : Color("Red400")
    }

    var body: some View {
        ZStack(alignment: .top) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: UI.screenSpacing) {
                    header

                    profileCard
                    passwordCard
                    emailCard

                    CancelButton(title: "Sign Out") {
                        Task {
                            await viewModel.signOutTapped()
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.horizontal, UI.cardHorizontalInset)
                }
                .padding(.horizontal, UI.horizontalPadding)
                .padding(.top, UI.topPadding)
                .padding(.bottom, UI.bottomPadding)
            }
            .background(Color("NeutralNeutral 100"))

            if viewModel.showsSuccessBanner {
                AuthNotificationBanner(
                    title: "Success",
                    message: viewModel.successMessage,
                    onClose: {
                        viewModel.dismissSuccessBanner()
                    }
                )
                .padding(.horizontal, UI.bannerHorizontalPadding)
                .padding(.top, UI.bannerTopPadding)
                .zIndex(1)
            }
        }
        .background(Color("NeutralNeutral 100").ignoresSafeArea())
        .task {
            await viewModel.loadProfileIfNeeded()
        }
    }

    private var header: some View {
        Text("Profile")
            .font(.custom("Poppins-Regular", size: LayoutConstants.titleFontSize))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding(.leading, UI.headerLeadingPadding)
    }

    private var profileCard: some View {
        VStack(alignment: .leading, spacing: UI.cardContentSpacing) {
            VStack(spacing: UI.photoSectionSpacing) {
                ZStack {
                    Circle()
                        .fill(Color("NeutralNeutral 400"))
                        .frame(width: UI.avatarSize, height: UI.avatarSize)
                        .skeleton(Circle(), isLoading: viewModel.isLoading)

                    if let photoURLString = viewModel.uploadedPhotoURL,
                       let photoURL = URL(string: photoURLString)
                    {
                        AsyncImage(url: photoURL) { phase in
                            switch phase {
                            case let .success(image):
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: UI.avatarSize, height: UI.avatarSize)
                                    .clipShape(Circle())

                            case .empty:
                                ProgressView()
                                    .frame(width: UI.avatarSize, height: UI.avatarSize)

                            case .failure:
                                if let photoData = viewModel.uploadedPhotoData,
                                   let uiImage = UIImage(data: photoData)
                                {
                                    Image(uiImage: uiImage)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: UI.avatarSize, height: UI.avatarSize)
                                        .clipShape(Circle())
                                } else {
                                    Image("Person")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: UI.avatarIconSize, height: UI.avatarIconSize)
                                        .foregroundStyle(Color("NeutralNeutral 0"))
                                }

                            @unknown default:
                                Image("Person")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: UI.avatarIconSize, height: UI.avatarIconSize)
                                    .foregroundStyle(Color("NeutralNeutral 0"))
                            }
                        }
                        .frame(width: UI.avatarSize, height: UI.avatarSize)
                        .id(photoURLString)

                    } else if let photoData = viewModel.uploadedPhotoData,
                              let uiImage = UIImage(data: photoData)
                    {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: UI.avatarSize, height: UI.avatarSize)
                            .clipShape(Circle())
                    } else {
                        Image("Person")
                            .resizable()
                            .scaledToFit()
                            .frame(width: UI.avatarIconSize, height: UI.avatarIconSize)
                            .foregroundStyle(Color("NeutralNeutral 0"))
                    }
                }

                PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                    Text("Upload Photo")
                        .font(.custom("Poppins-Regular", size: LayoutConstants.bigFontSize))
                        .foregroundStyle(Color("NeutralNeutral 900"))
                        .overlay(alignment: .bottom) {
                            Rectangle()
                                .frame(height: 1)
                                .foregroundStyle(Color("NeutralNeutral 900"))
                                .offset(y: 6)
                        }
                }
                .disabled(viewModel.isUploadingPhoto)
                .opacity(viewModel.isUploadingPhoto ? 0.6 : 1)
                .onChange(of: selectedPhotoItem) {
                    Task {
                        await viewModel.handlePhotoSelection(selectedPhotoItem)
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.top, UI.avatarTopPadding)

            VStack(alignment: .leading, spacing: UI.identitySpacing) {
                Text(viewModel.fullName)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.bigFontSize))
                    .foregroundStyle(Color("NeutralNeutral 900"))

                Text(viewModel.email)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                    .foregroundStyle(Color("Neutral600"))
            }

            VStack(alignment: .leading, spacing: UI.cardContentSpacing) {
                ValidatedTextField(
                    title: "First Name",
                    placeholder: "Enter your first name",
                    text: $viewModel.firstName,
                    helperText: "e.g. Jonson",
                    errorText: viewModel.firstNameError,
                    isLoading: viewModel.isLoading
                )
                .onChange(of: viewModel.firstName) {
                    viewModel.profileFieldsDidChange()
                }

                ValidatedTextField(
                    title: "Last Name",
                    placeholder: "Enter your last name",
                    text: $viewModel.lastName,
                    helperText: "e.g. Doe",
                    errorText: viewModel.lastNameError,
                    isLoading: viewModel.isLoading
                )
                .onChange(of: viewModel.lastName) {
                    viewModel.profileFieldsDidChange()
                }
            }

            if let warningText = viewModel.profileChangeWarning {
                Text(warningText)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                    .foregroundStyle(Color("Red400"))
            }

            if let errorText = viewModel.profileErrorMessage {
                Text(errorText)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                    .foregroundStyle(Color("Red400"))
            }

            if let photoErrorText = viewModel.photoErrorMessage {
                Text(photoErrorText)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                    .foregroundStyle(Color("Red400"))
            }

            ConfirmationButton(title: "Save Changes") {
                viewModel.saveProfileTapped()
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .disabled(viewModel.isProfileSaveDisabled)
            .opacity(viewModel.isProfileSaveDisabled ? 0.6 : 1)
        }
        .padding(UI.cardPadding)
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: UI.cardCornerRadius))
        .padding(.horizontal, UI.cardHorizontalInset)
    }

    private var passwordCard: some View {
        VStack(alignment: .leading, spacing: UI.cardContentSpacing) {
            Text("Change password")
                .font(.custom("Poppins-Regular", size: LayoutConstants.mainScreenTitle))
                .foregroundStyle(Color("NeutralNeutral 900"))
                .frame(maxWidth: .infinity, alignment: .center)

            VStack(alignment: .leading, spacing: UI.cardContentSpacing) {
                PasswordField(
                    title: "Old Password",
                    placeholder: "Enter old password",
                    text: $viewModel.oldPassword,
                    isSecure: $viewModel.isOldPasswordSecure,
                    textContentType: .password
                )

                PasswordField(
                    title: "New Password",
                    placeholder: "Enter new password",
                    text: $viewModel.newPassword,
                    isSecure: $viewModel.isNewPasswordSecure,
                    strengthText: viewModel.newPasswordStrengthText,
                    rules: viewModel.newPasswordRules,
                    showValidation: viewModel.showPasswordValidation,
                    textContentType: .newPassword
                )

                PasswordField(
                    title: "Confirm New Password",
                    placeholder: "Confirm new password",
                    text: $viewModel.confirmNewPassword,
                    isSecure: $viewModel.isConfirmPasswordSecure,
                    showValidation: viewModel.showPasswordValidation,
                    hintText: viewModel.confirmPasswordHintText,
                    hintColor: confirmPasswordHintColor,
                    textContentType: .none
                )
            }

            if let errorText = viewModel.passwordErrorMessage {
                Text(errorText)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                    .foregroundStyle(Color("Red400"))
            }

            ConfirmationButton(title: "Save Changes") {
                viewModel.savePasswordTapped()
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .disabled(viewModel.isPasswordSaveDisabled)
            .opacity(viewModel.isPasswordSaveDisabled ? 0.6 : 1)
        }
        .padding(UI.cardPadding)
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: UI.cardCornerRadius))
        .padding(.horizontal, UI.cardHorizontalInset)
    }

    private var emailCard: some View {
        VStack(alignment: .leading, spacing: UI.cardContentSpacing) {
            Text("Change Email")
                .font(.custom("Poppins-Regular", size: LayoutConstants.mainScreenTitle))
                .foregroundStyle(Color("NeutralNeutral 900"))
                .frame(maxWidth: .infinity, alignment: .center)

            if viewModel.isEmailCodeSent {
                emailVerificationContent
            } else {
                emailInputContent
            }

            if let errorText = viewModel.emailErrorMessage {
                Text(errorText)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                    .foregroundStyle(Color("Red400"))
            }
        }
        .padding(UI.cardPadding)
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: UI.cardCornerRadius))
        .padding(.horizontal, UI.cardHorizontalInset)
    }

    private var emailInputContent: some View {
        VStack(alignment: .leading, spacing: UI.cardContentSpacing) {
            Text("Current email: \(viewModel.email)")
                .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                .foregroundStyle(Color("NeutralNeutral 900"))

            ValidatedTextField(
                title: "New Email",
                placeholder: "Enter your New Email",
                text: $viewModel.newEmail,
                helperText: "e.g. username@domain.com",
                errorText: viewModel.newEmailError,
                keyboardType: .emailAddress
            )
            .onChange(of: viewModel.newEmail) {
                viewModel.emailFieldsDidChange()
            }

            ConfirmationButton(title: viewModel.isSendingEmailCode ? "Sending..." : "Send Code") {
                viewModel.sendEmailCodeTapped()
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .disabled(viewModel.isSendEmailCodeDisabled)
            .opacity(viewModel.isSendEmailCodeDisabled ? 0.6 : 1)
        }
    }

    private var emailVerificationContent: some View {
        VStack(alignment: .leading, spacing: UI.cardContentSpacing) {
            Text(viewModel.emailConfirmationMessage)
                .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                .foregroundStyle(Color("NeutralNeutral 900"))

            ValidatedTextField(
                title: "Verification Code",
                placeholder: "Enter verification code",
                text: $viewModel.verificationCode,
                helperText: "Enter the code sent to your email",
                errorText: viewModel.verificationCodeError,
                keyboardType: .numberPad
            )
            .onChange(of: viewModel.verificationCode) {
                viewModel.verificationCodeDidChange()
            }

            Button("Resend code") {
                viewModel.resendEmailCodeTapped()
            }
            .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
            .foregroundStyle(Color("Green200"))
            .disabled(viewModel.isSendingEmailCode)
            .opacity(viewModel.isSendingEmailCode ? 0.6 : 1)

            ConfirmationButton(title: viewModel.isConfirmingEmailChange ? "Saving..." : "Save Changes") {
                viewModel.confirmEmailTapped()
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .disabled(viewModel.isConfirmEmailDisabled)
            .opacity(viewModel.isConfirmEmailDisabled ? 0.6 : 1)

            CancelButton(title: "Back") {
                viewModel.backToEmailEditingTapped()
            }
            .frame(maxWidth: .infinity, alignment: .center)
        }
    }
}

#Preview {
    ProfileView(
        viewModel: ProfileViewModel(
            sessionManager: SessionManager(tokenManager: AccessTokenManager(), userManager: UserManager()),
            authCoordinator: AuthCoordinator(),
            validator: ProfileValidator(),
            profileManager: MockProfileManager()
        )
    )
}
