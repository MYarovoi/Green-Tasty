//
//  ValidatedTextField.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 10.03.2026.
//

import SwiftUI

struct ValidatedTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    let helperText: String
    let errorText: String?
    var keyboardType: UIKeyboardType = .default
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.custom("Poppins-Regular", size: 14))
                .foregroundStyle(Color(.black))
            
            TextField(placeholder, text: $text)
                .font(.custom("Poppins-Regular", size: 14))
                .keyboardType(keyboardType)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding(.horizontal, 12)
                .frame(height: 44)
                .background(Color(.systemGray6))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(errorText == nil ? Color.gray.opacity(0.3) : Color.red, lineWidth: 1)
                )
                .cornerRadius(8)
            
            Text(errorText ?? helperText)
                .font(.custom("Poppins-Regular", size: 12))
                .foregroundColor(errorText == nil ? .gray : .red)
        }
    }
}
