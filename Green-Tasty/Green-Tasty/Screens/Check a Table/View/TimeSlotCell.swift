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
    let table: TableAvailability

    var body: some View {
        Button {
            presentReservationForm()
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

    // MARK: - Private Methods

    private func presentReservationForm() {
        var timeTo: String {
            guard let date = startTime.toDate() else {
                return ""
            }

            let endDate = date.addingTimeInterval(90 * 60)
            return endDate.toString
        }
        
        let parameters = viewModel.makeReservationParameters(for: table, timeFrom: startTime, timeTo: timeTo)
        let reservationRoute = AppRoute.reservationForm(reservationParameters: parameters)
        viewModel.coordinator.presentSheet(reservationRoute)
    }
}

#Preview {
    TimeSlotCell(viewModel: CheckTablesViewModel(restaurantManager: MockRestaurantManager(), coordinator: AppCoordinator()),
                 startTime: "12:00",
                 endTime: "13:30",
                 table: TableAvailability(locationId: "loc-1",
                                          locationAddress: "48 Rustaveli Avenue",
                                          tableNumber: 2,
                                          capacity: 3,
                                          availableSlots: [""]))
}
