//
//  StartBookingScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct StartBookingScreen: View {
    let viewModel: BookingViewModel
    
    var body: some View {
        VStack {
            DropdownMenu(viewModel: viewModel)
            
            Spacer()
            
            ConfirmationButton(title: "Find a Table") {
                //TODO: - Integrate API call
                print("DEBUG: Find a Table button pressed")
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Text("Book a Table")
                    .foregroundStyle(Color("Green200"))
                    .font(.custom("Poppins-Regular", size: 32))
                    .fontWeight(.medium)
            }
        }
        .background {
            Image("bookingScreenBackground")
                .resizable()
                .scaledToFill()
                .overlay(Color("BookingBackground").opacity(0.8))
                .ignoresSafeArea()
        }
        .task {
            await viewModel.fetchRestaurants()
        }
    }
}

#Preview {
    NavigationStack {
        StartBookingScreen(viewModel: BookingViewModel(restaurantManager: MOCK_RestaurantManager()))
    }
}
