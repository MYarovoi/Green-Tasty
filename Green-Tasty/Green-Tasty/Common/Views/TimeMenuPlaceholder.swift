//
//  TimeMenuPlaceholder.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import SwiftUI

struct TimeMenuPlaceholder: View {
    private typealias UI = LayoutConstants
    
    var lable: String
    var isExpanded: Bool
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            HStack {
                Image("Clock")
                    .resizable()
                    .frame(width: UI.cellImageSize, height: UI.cellImageSize)
                
                Text(lable)
                    .font(.custom("Poppins-Regular", size: UI.fontSize))
                    .fontWeight(.light)
                
                Spacer()
                
                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
            }
            .padding(.horizontal)
            .frame(height: UI.buttonHeight)
            .foregroundStyle(Color("NeutralNeutral 900"))
            .background(Color("NeutralNeutral 0"))
            .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))
            .overlay {
                RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                    .stroke(isExpanded ? Color("Green200") : Color("NeutralNeutral 200"), lineWidth: UI.buttonBorderLineWidth)
            }
        }
    }
}

#Preview {
    TimeMenuPlaceholder(lable: "12:00",
                        isExpanded: false,
                        action: { })
}
