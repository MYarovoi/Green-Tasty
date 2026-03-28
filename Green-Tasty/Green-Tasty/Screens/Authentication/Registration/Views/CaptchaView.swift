//
//  CaptchaView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 23.03.2026.
//

import SwiftUI

struct CaptchaView: View {
    private typealias UI = LayoutConstants.Captcha
    
    let text: String
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: UI.cornerRadius)
                .fill(Color("GreenGreen 100"))
                .frame(height: UI.imageHeight)
            
            captchaLines
            
            Text(text)
                .font(.system(size: UI.titleFontSize, weight: .black, design: .rounded))
                .tracking(UI.letterSpacing)
                .foregroundStyle(Color.black)
                .rotationEffect(.degrees(UI.textRotation))
        }
        .frame(width: UI.maxWidth, alignment: .leading)
    }
    
    private var captchaLines: some View {
        ZStack {
            Rectangle()
                .fill(Color.black)
                .frame(width: UI.firstLineWidth, height: UI.lineHeight)
                .rotationEffect(.degrees(UI.firstLineRotation))
                .offset(x: UI.firstLineOffsetX, y: UI.firstLineOffsetY)
            
            Rectangle()
                .fill(Color.black)
                .frame(width: UI.secondLineWidth, height: UI.lineHeight)
                .rotationEffect(.degrees(UI.secondLineRotation))
                .offset(x: UI.secondLineOffsetX, y: UI.secondLineOffsetY)
        }
        .opacity(UI.linesOpacity)
    }
}

#Preview {
    CaptchaView(text: "2MPJH")
        .padding()
        .background(Color("NeutralNeutral 100"))
}
