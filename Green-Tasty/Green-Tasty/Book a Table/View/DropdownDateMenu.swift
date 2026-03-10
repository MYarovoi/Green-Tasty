//
//  DropdownDateMenu.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct DropdownDateMenu: View {
    @State var selectedOption: String = "Select a Date"
    @State private var isExpanded: Bool = false
    @Binding var viewModel: BookingViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button {
                isExpanded.toggle()
            } label: {
                HStack {
                    Image("Calendar")
                        .resizable()
                        .frame(width: 24, height: 24)
                    
                    Text(viewModel.hasSelectedDate ? viewModel.selectedDate.formatted(.dateTime.month(.abbreviated).day().year().locale(Locale(identifier: "en_US"))) : selectedOption)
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
                DatePicker("",
                           selection: $viewModel.selectedDate,
                           in: Calendar.current.startOfDay(for: Date())...,
                           displayedComponents: .date)
                .datePickerStyle(.graphical)
                .background(Color("NeutralNeutral 0"))
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color("Green200"), lineWidth: 1)
                }
                .onChange(of: viewModel.selectedDate) { _, _ in
                    isExpanded = false
                    viewModel.hasSelectedDate = true
                }
            }
        }
    }
}

#Preview {
    DropdownDateMenu(viewModel: .constant(BookingViewModel(restaurantManager: MOCK_RestaurantManager())))
}
