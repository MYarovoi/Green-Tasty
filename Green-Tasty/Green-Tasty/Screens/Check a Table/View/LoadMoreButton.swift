//
//  LoadMoreButton.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 11.03.2026.
//

import SwiftUI

struct LoadMoreButton: View {
    private typealias UI = LayoutConstants

    let viewModel: CheckTablesViewModel
    let table: TableAvailability

    var body: some View {
        Button {
            viewModel.toggleTableExpansion(table)
        } label: {
            HStack {
                Image(systemName: viewModel.isTableExpanded(table) ? "minus" : "plus")
                    .font(.system(size: UI.TimeSlotCell.imageSize))
                    .foregroundColor(Color("Green200"))

                Text(viewModel.isTableExpanded(table) ? "Hide" : "Show all")
                    .font(.custom("Poppins-Regular", size: UI.fontSize))
                    .fontWeight(.medium)
                    .foregroundStyle(Color("NeutralNeutral 900"))
            }
            .padding(.horizontal)
            .frame(height: UI.buttonHeight)
            .frame(maxWidth: .infinity)
            .overlay {
                RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                    .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
            }
        }
    }
}

#Preview {
    LoadMoreButton(
        viewModel: CheckTablesViewModel(restaurantManager: MockRestaurantManager(), coordinator: AppCoordinator()),
        table: TableAvailability(locationId: "loc-1",
                                 locationAddress: "48 Rustaveli Avenue",
                                 tableNumber: 2,
                                 capacity: 3,
                                 availableSlots: ["10:00", "11:00", "12:00"])
    )
}
