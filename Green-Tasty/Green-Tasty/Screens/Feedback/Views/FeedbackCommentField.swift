//
//  FeedbackCommentField.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 30.03.2026.
//

import SwiftUI

struct FeedbackCommentField: View {
    private typealias UI = LayoutConstants.Feedback
    
    @Binding var text: String
    let placeholder: String
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: UI.commentCornerRadius)
                .stroke(Color("NeutralNeutral 200"), lineWidth: LayoutConstants.buttonBorderLineWidth)
                .background(
                    RoundedRectangle(cornerRadius: UI.commentCornerRadius)
                        .fill(Color("NeutralNeutral 0"))
                )
            
            if text.isEmpty {
                Text(placeholder)
                    .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                    .foregroundStyle(Color("NeutralNeutral 400"))
                    .padding(.horizontal, UI.placeholderHorizontalPadding)
                    .padding(.vertical, UI.placeholderVerticalPadding)
            }
            
            TextEditor(text: $text)
                .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                .scrollContentBackground(.hidden)
                .background(Color.clear)
                .padding(.horizontal, UI.textEditorHorizontalPadding)
                .padding(.vertical, UI.textEditorVerticalPadding)
        }
        .frame(height: UI.commentFieldHeight)
    }
}

#Preview {
    FeedbackCommentField(
        text: .constant("Very nice service and friendly staff."),
        placeholder: "Add your comments"
    )
    .padding()
}
