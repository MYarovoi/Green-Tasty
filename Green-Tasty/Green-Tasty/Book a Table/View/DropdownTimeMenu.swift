//
//  TimePicker.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct DropdownTimeMenu: View {
    @State var selectedOption: String = "Select a Time"
    @State private var isExpanded: Bool = false
    @Binding var viewModel: BookingViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button {
                isExpanded.toggle()
            } label: {
                HStack {
                    Image("Clock")
                        .resizable()
                        .frame(width: 24, height: 24)
                    
                    Text(viewModel.hasSelectedTime ? viewModel.selectedTime.formatted(.dateTime.hour(.defaultDigits(amPM: .abbreviated)).minute().locale(Locale(identifier: "en_US"))) : selectedOption)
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
                VStack {
                    HStack {
                        Spacer()
                        
                        Button("Done") {
                            viewModel.hasSelectedTime = true
                            isExpanded = false
                        }
                        .padding()
                    }
                    
                    DatePicker("",
                               selection: $viewModel.selectedTime,
                               in: Date()...,
                               displayedComponents: .hourAndMinute)
                    .datePickerStyle(.wheel)
                }
                .background(Color("NeutralNeutral 0"))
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
    DropdownTimeMenu(viewModel: .constant(BookingViewModel(restaurantManager: MOCK_RestaurantManager())))
}
