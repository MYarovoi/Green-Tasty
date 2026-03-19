//
//  ConfirmationScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 13.03.2026.
//

import SwiftUI

struct ConfirmationScreen: View {
    private typealias UI = LayoutConstants
    
    let viewModel: BookTableViewModel
    let bookingResponse: BookingResponse
    
    var bookingInterval: String {
        guard let startDate = bookingResponse.timeSlot.toDate() else {
            return ""
        }
        
        let endDate = Calendar.current.date(byAdding: .minute, value: 90, to: startDate) ?? startDate
        
        return "\(startDate.toString) - \(endDate.toString)"
    }
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension ConfirmationScreen {
    private var screen: some View {
        VStack {
            header
            logo
            bookingInfo
            text
            buttons
        }
        .padding(.horizontal)
        .background(Color("NeutralNeutral 100"))
    }
    
    private var header: some View {
        Header(title: "Reservation Confirmed") {
            viewModel.coordinator.dismissSheet()
        }
    }
    
    private var logo: some View {
        VStack {
            Image("Logo")
                .resizable()
                .frame(width: UI.ConfirmationScreen.imageSize, height: UI.ConfirmationScreen.imageSize)
            
            Text("Green & Tasty")
        }
        .padding(.vertical)
    }
    
    @ViewBuilder
    private var bookingInfo: some View {
        HStack {
            Image("Location")
                .renderingMode(.template)
                .foregroundStyle(Color("Green200"))
            
            Text(bookingResponse.locationAddress)
                .font(.custom("Poppins-Medium", size: UI.fontSize))
        }
        .padding(.bottom)
        
        VStack(alignment: .leading, spacing: UI.dropdownSpacing) {
            ConfirmationCell(imageName: "Calendar_booking", title: bookingResponse.date)
            ConfirmationCell(imageName: "Clock_booking", title: bookingInterval)
            ConfirmationCell(imageName: "People_booking", title: "\(bookingResponse.guestsNumber) people")
            ConfirmationCell(imageName: "Table", title: "Table #\(viewModel.table.tableNumber)")
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: UI.bigFontSize))
    }
    
    @ViewBuilder
    private var text: some View {
        Text("If you need to modify or cancel your reservation, you can do so up to 30 min. before the reservation time.")
            .font(.custom("Poppins-Light", size: UI.fontSize))
            .padding(.vertical)
        
        Spacer()
    }
    
    private var buttons: some View {
        VStack(spacing: UI.dropdownSpacing) {
            ConfirmationButton(title: "Edit Reservation") {
                //TODO: - ADD ACTION
            }
            
            CancelButton(title: "Cancel Reservation") {
                //TODO: - ADD ACTION
            }
        }
    }
}

#Preview {
    ConfirmationScreen(viewModel: BookTableViewModel(bookingManager: MOCK_BookingManager(),
                                                     coordinator: AppCoordinator(),
                                                     table: TableAvailability(locationId: "loc-1",
                                                                              locationAddress: "48 Rustaveli Avenue",
                                                                              tableNumber: 2,
                                                                              capacity: 2,
                                                                              availableSlots: [""]),
                                                     date: "Oct 14, 2024",
                                                     guestCount: 2,
                                                     timeFrom: "12:00"),
                       bookingResponse: BookingResponse(id: "loca-1",
                                                        status: "OK",
                                                        locationAddress: "48 Rustaveli Avenue",
                                                        date: "Oct 14, 2024",
                                                        timeSlot: "12:00",
                                                        preOrder: "",
                                                        guestsNumber: "2",
                                                        feedbackId: ""))
}
