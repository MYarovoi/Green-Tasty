//
//  TimeMenuCell.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import SwiftUI

struct TimeMenuCell: View {
    private typealias UI = LayoutConstants
    
    let slotTime: String
    let action: (String) -> Void
    
    var body: some View {
        Button {
            action(slotTime)
        } label: {
            HStack {
                Image("Clock")
                    .renderingMode(.template)
                    .resizable()
                    .frame(width: UI.TimeSlotCell.imageSize, height: UI.TimeSlotCell.imageSize)
                    .foregroundStyle(Color("Green200"))
                
                Text(slotTime)
                    .font(.custom("Poppins-Medium", size: UI.fontSize))
                    .foregroundStyle(Color("NeutralNeutral 900"))
                
                Spacer()
            }
            .padding(.horizontal)
            .frame(height: UI.buttonHeight)
            .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))
            .overlay {
                RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                    .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
            }
        }
    }
}

#Preview {
    TimeMenuCell(slotTime: "12:00", action: { _ in })
}
