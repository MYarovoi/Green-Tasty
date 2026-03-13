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
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(title)
                    .font(.custom("Poppins-Regular", size: 14))
                    .foregroundColor(.black)
                
                Spacer()
                
                if let strengthText, !text.isEmpty {
                    HStack(spacing: 4) {
                        Circle()
                            .fill(strengthColor(for: strengthText))
                            .frame(width: 6, height: 6)
                        
                        Text(strengthText)
                            .font(.custom("Poppins-Regular", size: 12))
                            .foregroundColor(strengthColor(for: strengthText))
                    }
                }
            }
            
            HStack {
                Group {
                    if isSecure {
                        SecureField(placeholder, text: $text)
                            .font(.custom("Poppins-Regular", size: 14))
                    } else {
                        TextField(placeholder, text: $text)
                            .font(.custom("Poppins-Regular", size: 14))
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
            .padding(.horizontal, 12)
            .frame(height: 44)
            .background(Color(.systemGray6))
            .overlay (
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isError ? Color.red : Color.gray.opacity(0.3), lineWidth: 1)
            )
            .cornerRadius(8)
            
            if let errorText {
                if showsErrorBullet {
                    HStack(alignment: .top, spacing: 6) {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 6, height: 6)
                            .padding(.top, 5)
                        
                        Text(errorText)
                            .font(.custom("Poppins-Regular", size: 12))
                            .foregroundColor(.red)
                    }
                } else {
                    Text(errorText)
                        .font(.custom("Poppins-Regular", size: 12))
                        .foregroundColor(.red)
                }
            }
            
            if let hintText, let hintColor {
                HStack(alignment: .top, spacing: 6) {
                    Circle()
                        .fill(hintColor)
                        .frame(width: 6, height: 6)
                        .padding(.top, 5)
                    
                    Text(hintText)
                        .font(.custom("Poppins-Regular", size: 12))
                        .foregroundColor(hintColor)
                }
            }
            
            if !rules.isEmpty {
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(rules) { rule in
                        HStack(alignment: .top, spacing: 6) {
                            Circle()
                                .fill(ruleColor(for: rule))
                                .frame(width: 6, height: 6)
                                .padding(.top, 5)
                            
                            Text(rule.title)
                                .font(.custom("Poppins-Regular", size: 12))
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
            return .green
        case "Medium":
            return .orange
        default:
            return .red
        }
    }
    
    private func ruleColor(for rule: PasswordRule) -> Color {
        if text.isEmpty && !showValidation {
            return .gray
        }
        
        return rule.isValid ? .green : .red
    }
}

