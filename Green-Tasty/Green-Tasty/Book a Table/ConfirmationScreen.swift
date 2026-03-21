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
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.timeZone = TimeZone.current
        
        guard let date = formatter.date(from: bookingResponse.date) else {
            return bookingResponse.date
        }
        
        let displayFormatter = DateFormatter()
        displayFormatter.dateStyle = .long
        displayFormatter.timeZone = TimeZone.current
        displayFormatter.locale = Locale(identifier: "en_US")
        
        return displayFormatter.string(from: date)
    }
    
    var bookingInterval: String {
        guard let startTime = bookingResponse.timeFrom.toDate() else {
            return ""
        }
        
        let endTime = Calendar.current.date(byAdding: .minute, value: 90, to: startTime) ?? startTime
        
        return "\(startTime.toString) - \(endTime.toString)"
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
        .padding()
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
            
            Text(viewModel.table.locationAddress)
                .font(.custom("Poppins-Medium", size: UI.fontSize))
        }
        .padding(.bottom)
        
        VStack(alignment: .leading, spacing: UI.dropdownSpacing) {
            ConfirmationCell(imageName: "Calendar_booking", title: formattedDate)
            ConfirmationCell(imageName: "Clock_booking", title: bookingInterval)
            ConfirmationCell(imageName: "People_booking", title: "\(bookingResponse.guestsNumber) people")
            ConfirmationCell(imageName: "Table_booking", title: "Table #\(viewModel.table.tableNumber)")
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
                Task{
                    try await viewModel.cancelReservation()
                }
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
                       bookingResponse: BookingResponse(
                        reservationId: "c5fef434-71f1-4faa-a34b-851e70963d36",
                        status: "RESERVED",
                        locationId: "loc-1",
                        tableNumber: 2,
                        date: "2026-03-20",
                        timeFrom: "12:00",
                        timeTo: "13:30",
                        guestsNumber: 2,
                        customerId: "customer-1",
                        assignedWaiterId: "waiter-1"
                       ))
}
