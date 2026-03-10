//
//  GuestsPicker.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct GuestsPicker: View {
    @Binding var viewModel: BookingViewModel
    
    var body: some View {
        VStack {
            HStack {
                Image("People")
                    .resizable()
                    .frame(width: 24, height: 24)
                
                Text("Guests")
                    .font(.custom("Poppins-Regular", size: 14))
                    .fontWeight(.light)
                
                Spacer()
                
                HStack(spacing: 16) {
                    GuestsPickerButton(image: "minus") {
                        viewModel.decrementGuestCount()
                    }
                    
                    Text("\(viewModel.guestCount)")
                        .font(.custom("Poppins-Regular", size: 14))
                        .fontWeight(.medium)
                        .foregroundStyle(Color("NeutralNeutral 900"))
                    
                    GuestsPickerButton(image: "plus") {
                        viewModel.incrementGuestCount()
                    }
                }
            }
            .frame(height: 48)
            .padding(.horizontal)
        }
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color("NeutralNeutral 200"), lineWidth: 1)
        }
    }
}

#Preview {
    GuestsPicker(viewModel: .constant(BookingViewModel(restaurantManager: MOCK_RestaurantManager())))
}
