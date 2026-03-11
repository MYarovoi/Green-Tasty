//
//  DropdownDateMenu.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct DropdownDateMenu: View {
    private typealias UI = LayoutConstants
    
    @State var selectedOption: String = "Select a Date"
    @State private var isExpanded: Bool = false
    @Binding var viewModel: BookingViewModel
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension DropdownDateMenu {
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
                Image("Calendar")
                    .resizable()
                    .frame(width: UI.cellImageSize, height: UI.cellImageSize)
                
                Text(viewModel.hasSelectedDate ? viewModel.selectedDate.formatted(.dateTime.month(.abbreviated).day().year().locale(Locale(identifier: "en_US"))) : selectedOption)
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
        DatePicker("",
                   selection: $viewModel.selectedDate,
                   in: Calendar.current.startOfDay(for: Date())...,
                   displayedComponents: .date)
        .datePickerStyle(.graphical)
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))
        .overlay {
            RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
        }
        .onChange(of: viewModel.selectedDate) { _, _ in
            isExpanded = false
            viewModel.hasSelectedDate = true
        }
    }
}

#Preview {
    DropdownDateMenu(viewModel: .constant(BookingViewModel(restaurantManager: MOCK_RestaurantManager())))
}
