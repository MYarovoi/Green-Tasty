//
//  TimeSlotCell.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 11.03.2026.
//

import SwiftUI

struct TimeSlotCell: View {
    private typealias UI = LayoutConstants
    
    let viewModel: CheckTablesViewModel
    let startTime: String
    let endTime: String
    let tableNumber: String
    
    var body: some View {
        Button {
            guard let restaurant = viewModel.selectedRestaurant else { return }
            let slots = viewModel.availableTables.flatMap { $0.availableSlots }
            
            
            viewModel.coordinator.presentSheet(.reservationForm(restaurantId: restaurant.id,
                                                                tableNumber: tableNumber,
                                                                date: viewModel.dateString,
                                                                guestCount: viewModel.guestCount,
                                                                timeFrom: startTime,
                                                                restaurantAdress: restaurant.address,
                                                                availabeSlots: slots))
        } label: {
            HStack {
                Image("Clock")
                    .renderingMode(.template)
                    .resizable()
                    .frame(width: UI.TimeSlotCell.imageSize, height: UI.TimeSlotCell.imageSize)
                    .foregroundStyle(Color("Green200"))
                
                Text("\(viewModel.formatSlot(startTime)) - \(viewModel.formatSlot(endTime))")
                    .font(.custom("Poppins-Medium", size: UI.fontSize))
                    .foregroundStyle(Color("NeutralNeutral 900"))
                
                Spacer()
            }
            .padding(.horizontal)
            .frame(height: UI.buttonHeight)
            .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))
            .overlay {
                RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                    .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
            }
        }
    }
}

#Preview {
    TimeSlotCell(viewModel: CheckTablesViewModel(restaurantManager: MOCK_RestaurantManager(), coordinator: AppCoordinator()),
                 startTime: "12:00",
                 endTime: "13:30",
                 tableNumber: "2")
}
