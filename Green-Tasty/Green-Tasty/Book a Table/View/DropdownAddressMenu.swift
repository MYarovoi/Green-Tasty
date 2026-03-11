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
    @State private var isExpanded: Bool = false
    var viewModel: BookingViewModel
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension DropdownAddressMenu {
    private var screen: some View {
        VStack(alignment: .leading, spacing: UI.dropdownSpacing) {
            button
            
            if isExpanded {
                expanded
            }
        }
    }
    
    private var button: some View {
        Button {
            isExpanded.toggle()
        } label: {
            HStack {
                Image("Location")
                    .resizable()
                    .frame(width: UI.cellImageSize, height: UI.cellImageSize)
                
                
                Text(selectedOption)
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
    
    private var expanded: some View {
        VStack(spacing: 0) {
            ForEach(viewModel.restaurants) { restaurant in
                Button {
                    selectedOption = restaurant.address
                    viewModel.selectedRestaurant = restaurant
                    
                    isExpanded = false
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
    DropdownAddressMenu(viewModel: BookingViewModel(restaurantManager: MOCK_RestaurantManager()))
}
