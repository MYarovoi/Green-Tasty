//
//  GuestsPicker.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

protocol GuestsPickerProtocol {
    var guestsString: String { get set }
    func decrementGuestCount()
    func incrementGuestCount()
}

struct GuestsPicker: View {
    private typealias UI = LayoutConstants
    var viewModel: GuestsPickerProtocol
    let fieldConfig: FieldsConfiguration
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension GuestsPicker {
    private var buttonSection: some View {
        HStack(spacing: UI.GuestsPicker.spacing) {
            GuestsPickerButton(image: "minus") {
                viewModel.decrementGuestCount()
            }
            
            Text(viewModel.guestsString)
                .font(.custom("Poppins-Regular", size: UI.fontSize))
                .fontWeight(.medium)
                .foregroundStyle(Color("NeutralNeutral 900"))
            
            GuestsPickerButton(image: "plus") {
                viewModel.incrementGuestCount()
            }
        }
    }
    
    private var componentSection: some View {
        HStack {
            Image("People")
                .resizable()
                .renderingMode(.template)
                .frame(width: UI.cellImageSize, height: UI.cellImageSize)
                .foregroundStyle(fieldConfig.color)
            
            Text("Guests")
                .font(.custom("Poppins-Regular", size: UI.fontSize))
                .fontWeight(fieldConfig.fontWeight)
            
            Spacer()
            
            buttonSection
        }
        .frame(height: UI.GuestsPicker.frameHeight)
        .padding(.horizontal)
    }
    
    private var screen: some View {
        VStack {
            componentSection
        }
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))
        .overlay {
            RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                .stroke(Color("NeutralNeutral 200"), lineWidth: UI.buttonBorderLineWidth)
        }
    }
}

#Preview {
    GuestsPicker(
        viewModel: CheckTablesViewModel(restaurantManager: MOCK_RestaurantManager()),
        fieldConfig: .checkTable
    )
}
