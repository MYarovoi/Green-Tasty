//
//  TimeSlotCell.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 11.03.2026.
//

import SwiftUI

struct TimeSlotCell: View {
    let viewModel: BookingViewModel
    let startTime: String
    let endTime: String
    
    var body: some View {
        HStack {
            Image("Clock")
                .renderingMode(.template)
                .resizable()
                .frame(width: 16, height: 16)
                .foregroundStyle(Color("Green200"))
            
            Text("\(viewModel.formatSlot(startTime)) - \(viewModel.formatSlot(endTime))")
                .font(.custom("Poppins-Regular", size: 14))
                .fontWeight(.medium)
                .foregroundStyle(Color("NeutralNeutral 900"))
            
            Spacer()
        }
        .padding(.horizontal)
        .frame(height: 48)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color("Green200"), lineWidth: 1)
        }
    }
}

#Preview {
    TimeSlotCell(viewModel: BookingViewModel(restaurantManager: MOCK_RestaurantManager()),
                 startTime: "12:00",
                 endTime: "13:30")
}
