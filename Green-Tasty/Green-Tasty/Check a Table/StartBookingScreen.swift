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
    @State var viewModel: CheckTablesViewModel
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension StartBookingScreen {
    private var screen: some View {
        ScrollView {
            VStack(spacing: 0) {
                menu
                    .zIndex(2)
                
                if isExpanded {
                    AvailableTablesVeiw(viewModel: viewModel)
                        .zIndex(1)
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
            .task {
                await viewModel.fetchRestaurants()
            }
        }
        .scrollIndicators(.hidden)
        .background {
            Image("bookingScreenBackground")
                .resizable()
                .scaledToFill()
                .overlay(Color("BookingBackground").opacity(0.8))
                .ignoresSafeArea()
        }
    }
    
    private var menu: some View {
        VStack(spacing: UI.spacing) {
            DropdownAddressMenu(viewModel: viewModel)
                .zIndex(3)
            DropdownDateMenu(viewModel: viewModel)
                .zIndex(2)
            DropdownTimeMenu(viewModel: viewModel)
            .zIndex(1)
            GuestsPicker(viewModel: viewModel, fieldConfig: .checkTable)
            
            ConfirmationButton(title: "Find a Table") {
                //TODO: - Integrate API call
                Task {
                    viewModel.confirmSelection()
                    await viewModel.fetchAvailableTables()
                    
                    isExpanded = true
                }
            }
            .zIndex(0)
        }
        .padding()
        .frame(maxHeight: isExpanded ? nil : .infinity, alignment: .top)
    }
}

#Preview {
    NavigationStack {
        StartBookingScreen(viewModel: CheckTablesViewModel(restaurantManager: MOCK_RestaurantManager()))
    }
}
