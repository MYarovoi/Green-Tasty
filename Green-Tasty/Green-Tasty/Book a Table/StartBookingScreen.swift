//
//  StartBookingScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct StartBookingScreen: View {
    private typealias UI = LayoutConstants.StartBookingScreen
    
    @State private var isExpanded: Bool = false
    @State var viewModel: BookingViewModel
    
    var body: some View {
       screen
    }
}

//MARK: - Private UI components
private extension StartBookingScreen {
    private var screen: some View {
        VStack(spacing: 0) {
            menu
            
            if isExpanded {
                AvailableTablesVeiw(viewModel: viewModel)
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Text("Book a Table")
                    .foregroundStyle(Color("Green200"))
                    .font(.custom("Poppins-Regular", size: UI.titleFontSize))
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
    
    private var menu: some View {
        VStack(spacing: UI.spacing) {
            DropdownAddressMenu(viewModel: viewModel)
            DropdownDateMenu(viewModel: $viewModel)
            DropdownTimeMenu(viewModel: $viewModel)
            GuestsPicker(viewModel: viewModel)
            
            ConfirmationButton(title: "Find a Table") {
                //TODO: - Integrate API call
                Task {
                    await viewModel.fetchAvailableTables()
                    
                    print(viewModel.availableTables)
                    isExpanded = true
                }
            }
        }
        .padding()
        .frame(maxHeight: isExpanded ? nil : .infinity, alignment: .top)
    }
}

#Preview {
    NavigationStack {
        StartBookingScreen(viewModel: BookingViewModel(restaurantManager: MOCK_RestaurantManager()))
    }
}
