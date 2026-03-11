//
//  TimePicker.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct DropdownTimeMenu: View {
    private typealias UI = LayoutConstants
    
    @State var selectedOption: String = "Select a Time"
    @State private var isExpanded: Bool = false
    @Binding var viewModel: BookingViewModel
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension DropdownTimeMenu {
    private var screen: some View {
        VStack(alignment: .leading, spacing: UI.dropdownSpacing) {
            button
            
            if isExpanded {
                expandedView
            }
        }
    }
    
    private var button: some View {
        Button {
            isExpanded.toggle()
        } label: {
            HStack {
                Image("Clock")
                    .resizable()
                    .frame(width: UI.cellImageSize, height: UI.cellImageSize)
                
                Text(viewModel.hasSelectedTime ? viewModel.selectedTime.formatted(.dateTime.hour(.defaultDigits(amPM: .abbreviated)).minute().locale(Locale(identifier: "en_US"))) : selectedOption)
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
    
    private var expandedView: some View {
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
        .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))
        .overlay {
            RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
        }
    }
}

#Preview {
    DropdownTimeMenu(viewModel: .constant(BookingViewModel(restaurantManager: MOCK_RestaurantManager())))
}
