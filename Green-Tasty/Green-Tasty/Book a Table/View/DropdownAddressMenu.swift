//
//  DropdownView.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct DropdownAddressMenu: View {
    @State var selectedOption: String = "All Locations"
    @State private var isExpanded: Bool = false
    @Binding var viewModel: BookingViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button {
                isExpanded.toggle()
            } label: {
                HStack {
                    Image("Location")
                        .resizable()
                        .frame(width: 24, height: 24)
                    
                    
                    Text(selectedOption)
                        .font(.custom("Poppins-Regular", size: 14))
                        .fontWeight(.light)
                    
                    
                    Spacer()
                    
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                }
                .padding(.horizontal)
                .frame(height: 48)
                .foregroundStyle(Color("NeutralNeutral 900"))
                .background(Color("NeutralNeutral 0"))
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(isExpanded ? Color("Green200") : Color("NeutralNeutral 200"), lineWidth: 1)
                }
            }
            
            if isExpanded {
                VStack(spacing: 0) {
                    ForEach(viewModel.restaurants) { restaurant in
                        Button {
                            selectedOption = restaurant.address
                            viewModel.selectedLocationId = restaurant.id
                            
                            isExpanded = false
                        } label: {
                            HStack {
                                Text(restaurant.address)
                                    .foregroundStyle(Color("NeutralNeutral 900"))
                                    .font(.custom("Poppins-Regular", size: 14))
                                    .fontWeight(.light)
                                    .padding(.horizontal)
                                
                                Spacer()
                            }
                            .frame(height: 32)
                            .background(selectedOption == restaurant.address ? Color("GreenGreen 100") : Color("NeutralNeutral 0"))
                        }
                    }
                }
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color("Green200"), lineWidth: 1)
                }
            }
        }
    }
}

#Preview {
    DropdownAddressMenu(viewModel: .constant(BookingViewModel(restaurantManager: MOCK_RestaurantManager())))
}
