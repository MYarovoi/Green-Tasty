//
//  ReservationScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 13.03.2026.
//

import SwiftUI

struct ReservationScreen: View {
    private typealias UI = LayoutConstants

    @State var viewModel: BookTableViewModel

    var body: some View {
        screen
    }
}

// MARK: - Private UI components

private extension ReservationScreen {
    private var header: some View {
        Header(title: "Make a Reservation", action: {
            viewModel.coordinator.dismissSheet()
        })
        .padding(.bottom)
    }

    @ViewBuilder
    private var textInfo: some View {
        Text("You are making a reservation at \(Text(viewModel.table.locationAddress).fontWeight(.semibold)), \(Text("Table \(viewModel.table.tableNumber)").fontWeight(.semibold)), for \(Text(viewModel.parameters.date).fontWeight(.semibold))")
            .font(.custom("Poppins-Light", size: UI.fontSize))

        Text("Guests")
            .font(.custom("Poppins-Medium", size: UI.bigFontSize))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding(.top)

        VStack(alignment: .leading, spacing: UI.elementSpacing) {
            Text("Please specify the number of guests.")
            Text("Table seating capacity: \(viewModel.table.capacity) people")
        }
        .font(.custom("Poppins-Light", size: UI.fontSize))

        GuestsPicker(viewModel: viewModel, fieldConfig: .bookTable)

        VStack(alignment: .leading, spacing: UI.elementSpacing) {
            Text("Time")
                .font(.custom("Poppins-Medium", size: UI.bigFontSize))
                .foregroundStyle(Color("NeutralNeutral 900"))

            Text("Please choose your preferred time from the dropdowns below")
                .font(.custom("Poppins-Light", size: UI.fontSize))
        }
        .padding(.vertical)
    }

    private var dropdown: some View {
        VStack(spacing: UI.ReservationScreen.stackSpacing) {
            VStack(alignment: .leading, spacing: UI.ReservationScreen.spacing) {
                Text("From")
                TimeMenuPlaceholder(lable: viewModel.parameters.timeFrom,
                                    isExpanded: viewModel.timeFromIsExtended)
                {
                    viewModel.timeFromIsExtended.toggle()
                }

                if viewModel.timeFromIsExtended {
                    TimeMenu(availableTime: viewModel.table.availableSlots,
                             action: { time in
                                 viewModel.validateAndSetTimeFrom(time)
                                 viewModel.timeFromIsExtended = false
                             })
                }
            }

            VStack(alignment: .leading, spacing: UI.elementSpacing) {
                Text("To")
                TimeMenuPlaceholder(lable: viewModel.parameters.timeTo,
                                    isExpanded: viewModel.timeToIsExtended)
                {
                    viewModel.timeToIsExtended.toggle()
                }

                if viewModel.timeToIsExtended {
                    TimeMenu(availableTime: viewModel.availableEndTimeSlots,
                             action: { time in
                                 viewModel.validateAndSetTimeTo(time)
                                 viewModel.timeToIsExtended = false
                             })
                }
            }
        }
    }

    @ViewBuilder
    private var screen: some View {
        ScrollView {
            VStack(alignment: .leading) {
                header
                textInfo
                dropdown
            }
            .padding()
        }
        .background(Color("NeutralNeutral 100"))
        .scrollIndicators(.hidden)
        .alert(
            "Invalid Time Range",
            isPresented: $viewModel.isTimeValid
        ) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("The end time must be after the start time. Please adjust your selection.")
        }

        Spacer()

        ConfirmationButton(title: "Make a Reservation") {
            Task {
                try await viewModel.makeReservation()
            }
        }
    }
}

#Preview {
    let tm = AccessTokenManager()
    let um = UserManager()
    let coordinator = AppCoordinator()

    NavigationStack {
        ReservationScreen(viewModel: BookTableViewModel(
            bookingManager: LiveBookingManager(sessionManager: SessionManager(tokenManager: tm, userManager: um)),
            coordinator: coordinator,
            parameters: ReservationParameters(
                table: TableAvailability(
                    locationId: "loc-1",
                    locationAddress: "48 Rustaveli Avenue",
                    tableNumber: 2,
                    capacity: 4,
                    availableSlots: ["12:00", "13:00", "14:00"]
                ),
                date: "2026-03-14",
                guestsNumber: 2,
                timeFrom: "12:00",
                timeTo: "12:00"
            )
        ))
    }
}
