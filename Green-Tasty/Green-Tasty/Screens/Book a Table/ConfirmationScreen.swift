//
//  ConfirmationScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 13.03.2026.
//

import SwiftUI

struct ConfirmationScreen: View {
    private typealias UI = LayoutConstants

    @Bindable var viewModel: BookTableViewModel
    let bookingResponse: BookingResponse

    var body: some View {
        screen
    }
}

// MARK: - Private UI components
private extension ConfirmationScreen {
    private var screen: some View {
        VStack {
            header
            logo
            bookingInfo
            text
            buttons
        }
        .alert(item: $viewModel.alert) { alert in
            Alert(
                    title: Text(alert.title),
                    message: Text(alert.message),
                    dismissButton: .default(Text("OK")) {
                        alert.onConfirm()
                    }
                )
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
            ConfirmationCell(imageName: "Calendar_booking", title: bookingResponse.date)
            ConfirmationCell(imageName: "Clock_booking", title: "\(bookingResponse.timeFrom) - \(bookingResponse.timeTo)")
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
        VStack(spacing: UI.elementSpacing) {
            ConfirmationButton(title: "Edit Reservation") {
                let reservation = ReservationItem(reservationId: bookingResponse.reservationId,
                                                  locationId: bookingResponse.locationId,
                                                  tableNumber: bookingResponse.tableNumber,
                                                  date: bookingResponse.date,
                                                  timeFrom: bookingResponse.timeFrom,
                                                  timeTo: bookingResponse.timeTo,
                                                  guestsNumber: bookingResponse.guestsNumber,
                                                  status: bookingResponse.status,
                                                  locationAddress: viewModel.table.locationAddress,
                                                  feedbackSecretCode: nil,
                                                  serviceFeedbackId: nil,
                                                  cuisineFeedbackId: nil)
                
                viewModel.editTapped(for: reservation)
            }

            CancelButton(title: "Cancel Reservation") {
                Task {
                    try await viewModel.cancelReservation()
                }
            }
        }
    }
}

#Preview {
    let tm = AccessTokenManager()
    let um = UserManager()
    let coordinator = AppCoordinator()
    
    ConfirmationScreen(
        viewModel: BookTableViewModel(
            bookingManager: LiveBookingManager(sessionManager: SessionManager(tokenManager: tm, userManager: um)),
            coordinator: coordinator,
            parameters: ReservationParameters(
                table: TableAvailability(
                    locationId: "loc-1",
                    locationAddress: "48 Rustaveli Avenue",
                    tableNumber: 2,
                    capacity: 2,
                    availableSlots: ["12:00"]
                ),
                date: "2024-10-14",
                guestsNumber: 2,
                timeFrom: "12:00",
                timeTo: "13:00"
            )
        ),
        bookingResponse: BookingResponse(
            reservationId: "c5fef434-71f1-4faa-a34b-851e70963d36",
            customerId: "customer-1",
            locationId: "loc-1",
            tableNumber: 2,
            date: "2026-03-20",
            timeFrom: "12:00",
            timeTo: "13:30",
            guestsNumber: 2,
            status: "RESERVED",
            assignedWaiterId: "waiter-1"
        )
    )
}
