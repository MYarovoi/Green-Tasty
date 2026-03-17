//
//  DropdownView.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct DropdownAddressMenu: View {
    private typealias UI = LayoutConstants
    
    @State var selectedOption: String = "All Locations"
    
    var viewModel: CheckTablesViewModel
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension DropdownAddressMenu {
    private var screen: some View {
        button
            .overlay(alignment: .top) {
                if viewModel.isExpandedAddressMenu {
                    VStack(spacing: UI.dropdownSpacing) {
                        Color.clear
                            .frame(height: UI.buttonHeight)
                        
                        expanded
                    }
                }
            }
    }
    
    private var button: some View {
        Button {
            viewModel.isExpandedAddressMenu.toggle()
            viewModel.isExpandedDateMenu = false
            viewModel.isExpandedTimeMenu = false
        } label: {
            HStack {
                Image("Location")
                    .resizable()
                    .frame(width: UI.cellImageSize, height: UI.cellImageSize)
                
                
                Text(selectedOption)
                    .font(.custom("Poppins-Regular", size: UI.fontSize))
                    .fontWeight(.light)
                
                Spacer()
                
                Image(systemName: viewModel.isExpandedAddressMenu ? "chevron.up" : "chevron.down")
            }
            .padding(.horizontal)
            .frame(height: UI.buttonHeight)
            .foregroundStyle(Color("NeutralNeutral 900"))
            .background(Color("NeutralNeutral 0"))
            .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))
            .overlay {
                RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                    .stroke(viewModel.isExpandedAddressMenu ? Color("Green200") : Color("NeutralNeutral 200"), lineWidth: UI.buttonBorderLineWidth)
            }
        }
    }
    
    private var expanded: some View {
        VStack(spacing: 0) {
            ForEach(viewModel.restaurants) { restaurant in
                Button {
                    selectedOption = restaurant.address
                    viewModel.pendingRestaurant = restaurant
                    
                    viewModel.isExpandedAddressMenu = false
                } label: {
                    HStack {
                        Text(restaurant.address)
                            .foregroundStyle(Color("NeutralNeutral 900"))
                            .font(.custom("Poppins-Regular", size: UI.fontSize))
                            .fontWeight(.light)
                            .padding(.horizontal)
                        
                        Spacer()
                    }
                    .frame(height: UI.DropdownAddressMenu.frameHeight)
                    .background(selectedOption == restaurant.address ? Color("GreenGreen 100") : Color("NeutralNeutral 0"))
                }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))
        .overlay {
            RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
        }
    }
}

#Preview {
    DropdownAddressMenu(viewModel: CheckTablesViewModel(restaurantManager: MOCK_RestaurantManager()))
}
