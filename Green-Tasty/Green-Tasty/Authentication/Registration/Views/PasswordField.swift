//
//  PasswordField.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 10.03.2026.
//

import SwiftUI

struct PasswordField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    @Binding var isSecure: Bool
    var isError: Bool = false
    var strengthText: String? = nil
    var rules: [PasswordRule] = []
    var showValidation: Bool = false
    var errorText: String? = nil
    var hintText: String? = nil
    var hintColor: Color? = nil
    var showsErrorBullet: Bool = false
    var textContentType: UITextContentType? = nil
    
    var body: some View {
        VStack(alignment: .leading, spacing: LayoutConstants.InputField.verticalSpacing) {
            HStack {
                Text(title)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.InputField.titleFontSize))
                    .foregroundColor(.black)
                
                Spacer()
                
                if let strengthText, !text.isEmpty {
                    HStack(spacing: LayoutConstants.Authentication.accountRowSpacing) {
                        Circle()
                            .fill(strengthColor(for: strengthText))
                            .frame(
                                width: LayoutConstants.InputField.bulletSize,
                                height: LayoutConstants.InputField.bulletSize
                            )
                        
                        Text(strengthText)
                            .font(.custom("Poppins-Regular", size: LayoutConstants.InputField.helperFontSize))
                            .foregroundColor(strengthColor(for: strengthText))
                    }
                }
            }
            
            HStack {
                Group {
                    if isSecure {
                        SecureField(placeholder, text: $text)
                            .font(.custom("Poppins-Regular", size: LayoutConstants.InputField.textFontSize))
                            .textContentType(textContentType)
                    } else {
                        TextField(placeholder, text: $text)
                            .font(.custom("Poppins-Regular", size: LayoutConstants.InputField.textFontSize))
                            .textContentType(textContentType)
                    }
                }
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                
                Button {
                    isSecure.toggle()
                } label: {
                    Image(systemName: isSecure ? "eye.slash" : "eye")
                        .foregroundColor(.black)
                    
                }
            }
            .padding(.horizontal, LayoutConstants.InputField.horizontalPadding)
            .frame(height: LayoutConstants.InputField.fieldHeight)
            .background(Color(.systemGray6))
            .overlay (
                RoundedRectangle(cornerRadius: LayoutConstants.InputField.cornerRadius)
                    .stroke(
                        isError ? Color("Red400") : Color("NeutralNeutral 200"),
                        lineWidth: LayoutConstants.buttonBorderLineWidth)
            )
            .cornerRadius(LayoutConstants.InputField.cornerRadius)
            
            if let errorText {
                if showsErrorBullet {
                    HStack(alignment: .top, spacing: LayoutConstants.InputField.verticalSpacing) {
                        Circle()
                            .fill(Color("Red400"))
                            .frame(
                                width: LayoutConstants.InputField.bulletSize,
                                height: LayoutConstants.InputField.bulletSize
                            )
                            .padding(.top, LayoutConstants.InputField.bulletTopPadding)
                        
                        Text(errorText)
                            .font(.custom("Poppins-Regular", size: LayoutConstants.InputField.helperFontSize))
                            .foregroundStyle(Color("Red400"))
                    }
                } else {
                    Text(errorText)
                        .font(.custom("Poppins-Regular", size: LayoutConstants.InputField.helperFontSize))
                        .foregroundStyle(Color("Red400"))
                }
            }
            
            if let hintText, let hintColor {
                HStack(alignment: .top, spacing: LayoutConstants.InputField.verticalSpacing) {
                    Circle()
                        .fill(hintColor)
                        .frame(
                            width: LayoutConstants.InputField.bulletSize,
                            height: LayoutConstants.InputField.bulletSize
                        )
                        .padding(.top, LayoutConstants.InputField.bulletTopPadding)
                    
                    Text(hintText)
                        .font(.custom("Poppins-Regular", size: LayoutConstants.InputField.helperFontSize))
                        .foregroundColor(hintColor)
                }
            }
            
            if !rules.isEmpty {
                VStack(alignment: .leading, spacing: LayoutConstants.InputField.rowSpacing) {
                    ForEach(rules) { rule in
                        HStack(alignment: .top, spacing: LayoutConstants.InputField.verticalSpacing) {
                            Circle()
                                .fill(ruleColor(for: rule))
                                .frame(
                                    width: LayoutConstants.InputField.bulletSize,
                                    height: LayoutConstants.InputField.bulletSize
                                )
                                .padding(.top, LayoutConstants.InputField.bulletTopPadding)
                            
                            Text(rule.title)
                                .font(.custom("Poppins-Regular", size: LayoutConstants.InputField.helperFontSize))
                                .foregroundColor(ruleColor(for: rule))
                        }
                    }
                }
            }
        }
    }
    
    private func strengthColor(for strength: String) -> Color {
        switch strength {
        case "Strong":
            return Color("Green200")
        case "Medium":
            return Color("Orange400")
        default:
            return Color("Red400")
        }
    }
    
    private func ruleColor(for rule: PasswordRule) -> Color {
        if text.isEmpty && !showValidation {
            return Color("NeutralNeutral 400")
        }
        
        return rule.isValid ? Color("Green200") : Color("Red400")
    }
}

#Preview("Password Default") {
    PasswordFieldDefaultPreview()
}

#Preview("Password Validation") {
    PasswordFieldValidationPreview()
}

#Preview("Confirm Password Error") {
    ConfirmPasswordFieldPreview()
}

private struct PasswordFieldDefaultPreview: View {
    @State private var password = ""
    @State private var isSecure = true
    
    var body: some View {
        PasswordField(
            title: "Password",
            placeholder: "Enter your Password",
            text: $password,
            isSecure: $isSecure,
            isError: false,
            rules: [
                PasswordRule(title: "At least one uppercase letter required", isValid: false),
                PasswordRule(title: "At least one lowercase letter required", isValid: false),
                PasswordRule(title: "At least one number required", isValid: false),
                PasswordRule(title: "At least one special character required", isValid: false),
                PasswordRule(title: "Password must be 8-16 characters long", isValid: false)
            ],
            showValidation: false,
            showsErrorBullet: true,
            textContentType: .newPassword
        )
        .padding()
        .background(Color("NeutralNeutral 100"))
    }
}

private struct PasswordFieldValidationPreview: View {
    @State private var password = "abc123!"
    @State private var isSecure = true
    
    var body: some View {
        PasswordField(
            title: "Password",
            placeholder: "Enter your Password",
            text: $password,
            isSecure: $isSecure,
            isError: true,
            strengthText: "Medium",
            rules: [
                PasswordRule(title: "At least one uppercase letter required", isValid: false),
                PasswordRule(title: "At least one lowercase letter required", isValid: true),
                PasswordRule(title: "At least one number required", isValid: true),
                PasswordRule(title: "At least one special character required", isValid: true),
                PasswordRule(title: "Password must be 8-16 characters long", isValid: false)
            ],
            showValidation: true,
            showsErrorBullet: true,
            textContentType: .newPassword
        )
        .padding()
        .background(Color("NeutralNeutral 100"))
    }
}

private struct ConfirmPasswordFieldPreview: View {
    @State private var confirmPassword = "abc123!"
    @State private var isSecure = true
    
    var body: some View {
        PasswordField(
            title: "Confirm Password",
            placeholder: "Confirm Password",
            text: $confirmPassword,
            isSecure: $isSecure,
            isError: true,
            hintText: "Confirm password must match password.",
            hintColor: Color("Red400"),
            showsErrorBullet: true,
            textContentType: .none
        )
        .padding()
        .background(Color("NeutralNeutral 100"))
    }
}
