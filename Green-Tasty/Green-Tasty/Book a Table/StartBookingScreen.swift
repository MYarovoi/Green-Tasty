//
//  StartBookingScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct StartBookingScreen: View {
    @State var viewModel: BookingViewModel
    
    var body: some View {
        VStack(spacing: 22) {
            DropdownAddressMenu(viewModel: $viewModel)
            DropdownDateMenu(viewModel: $viewModel)
            DropdownTimeMenu(viewModel: $viewModel)
            GuestsPicker(viewModel: $viewModel)
            
            ConfirmationButton(title: "Find a Table") {
                //TODO: - Integrate API call
                Task {
                    await viewModel.fetchAvailableTables()
                    print(viewModel.availableTables)
                }
            }
            
            Spacer()
        }
        .padding()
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
