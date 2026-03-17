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
    @Bindable var viewModel: CheckTablesViewModel
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension DropdownTimeMenu {
    private var screen: some View {
        button
            .overlay(alignment: .top) {
                if viewModel.isExpandedTimeMenu {
                    VStack(spacing: UI.dropdownSpacing) {
                        Color.clear
                            .frame(height: UI.buttonHeight)
                        
                        expandedView
                    }
                }
            }
            .onChange(of: viewModel.selectedDate) { _, _ in
                viewModel.hasSelectedTime = false
            }
    }
    
    private var button: some View {
        Button {
            viewModel.isExpandedTimeMenu.toggle()
            viewModel.isExpandedDateMenu = false
            viewModel.isExpandedAddressMenu = false
        } label: {
            HStack {
                Image("Clock")
                    .resizable()
                    .frame(width: UI.cellImageSize, height: UI.cellImageSize)
                
                Text(viewModel.hasSelectedTime ? viewModel.selectedTime.formatted(.dateTime.hour(.defaultDigits(amPM: .abbreviated)).minute().locale(Locale(identifier: "en_US"))) : selectedOption)
                    .font(.custom("Poppins-Regular", size: UI.fontSize))
                    .fontWeight(.light)
                
                Spacer()
                
                Image(systemName: viewModel.isExpandedTimeMenu ? "chevron.up" : "chevron.down")
            }
            .padding(.horizontal)
            .frame(height: UI.buttonHeight)
            .foregroundStyle(Color("NeutralNeutral 900"))
            .background(Color("NeutralNeutral 0"))
            .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))
            .overlay {
                RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                    .stroke(viewModel.isExpandedTimeMenu ? Color("Green200") : Color("NeutralNeutral 200"), lineWidth: UI.buttonBorderLineWidth)
            }
        }
    }
    
    private var expandedView: some View {
        VStack {
            HStack {
                Spacer()
                
                Button("Done") {
                    viewModel.hasSelectedTime = true
                    viewModel.isExpandedTimeMenu = false
                }
                .frame(width: 80, height: 80)
                .contentShape(Rectangle())
            }
            
            DatePicker("",
                       selection: $viewModel.selectedTime,
                       in: viewModel.availableTimeRange,
                       displayedComponents: .hourAndMinute)
            .datePickerStyle(.wheel)
            .labelsHidden()
            .frame(height: UI.TimePicker.frameHeight)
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
    DropdownTimeMenu(viewModel: CheckTablesViewModel(restaurantManager: MOCK_RestaurantManager()))
}
