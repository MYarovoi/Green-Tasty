//
//  ValidatedTextField.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 10.03.2026.
//

import SwiftUI

struct ValidatedTextField: View {
    private typealias UI = LayoutConstants.InputField

    let title: String
    let placeholder: String
    @Binding var text: String
    let helperText: String
    let errorText: String?
    var keyboardType: UIKeyboardType = .default
    var isLoading: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: UI.verticalSpacing) {
            Text(title)
                .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                .foregroundStyle(Color(.black))

            TextField(placeholder, text: $text)
                .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                .keyboardType(keyboardType)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding(.horizontal, UI.horizontalPadding)
                .frame(height: UI.fieldHeight)
                .background(Color(.systemGray6))
                .overlay(
                    RoundedRectangle(cornerRadius: UI.cornerRadius)
                        .stroke(
                            errorText == nil ? Color("NeutralNeutral 200") : Color("Red400"),
                            lineWidth: LayoutConstants.buttonBorderLineWidth
                        )
                )
                .cornerRadius(UI.cornerRadius)
                .skeleton(isLoading: isLoading)

            Text(errorText ?? helperText)
                .font(.custom("Poppins-Regular", size: UI.helperFontSize))
                .foregroundColor(errorText == nil ? Color("NeutralNeutral 400") : Color("Red400"))
        }
    }
}

#Preview("Default") {
    ValidatedTextFieldDefaultPreview()
}

#Preview("Error") {
    ValidatedTextFieldErrorPreview()
}

private struct ValidatedTextFieldDefaultPreview: View {
    @State private var text = ""

    var body: some View {
        ValidatedTextField(
            title: "Email",
            placeholder: "Enter your Email",
            text: $text,
            helperText: "e.g. username@domain.com",
            errorText: nil,
            keyboardType: .emailAddress
        )
        .padding()
        .background(Color("NeutralNeutral 100"))
    }
}

private struct ValidatedTextFieldErrorPreview: View {
    @State private var text = "john@"

    var body: some View {
        ValidatedTextField(
            title: "Email",
            placeholder: "Enter your Email",
            text: $text,
            helperText: "e.g. username@domain.com",
            errorText: "Invalid email address. Please ensure it follows the format: username@domain.com",
            keyboardType: .emailAddress
        )
        .padding()
        .background(Color("NeutralNeutral 100"))
    }
}
