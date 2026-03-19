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
    
    let table: TableAvailability
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension ReservationScreen {
    private var header: some View {
        Header(title: "Make a Reservation", action: {
            viewModel.coordinator.dismissSheet()
        })
        .padding(.bottom)
    }
    
    @ViewBuilder
    private var textInfo: some View {
        Text("You are making a reservation at \(Text(table.locationAddress).fontWeight(.semibold)), \(Text("Table \(table.tableNumber)").fontWeight(.semibold)), for \(Text(viewModel.date).fontWeight(.semibold))")
            .font(.custom("Poppins-Light", size: UI.fontSize))
        
        Text("Guests")
            .font(.custom("Poppins-Medium", size: UI.bigFontSize))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding(.top)
        
        VStack(alignment: .leading, spacing: UI.dropdownSpacing) {
            Text("Please specify the number of guests.")
            Text("Table seating capacity: 4 people")
        }
        .font(.custom("Poppins-Light", size: UI.fontSize))
        
        GuestsPicker(viewModel: viewModel, fieldConfig: .bookTable)
        
        VStack(alignment: .leading, spacing: UI.dropdownSpacing) {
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
                TimeMenuPlaceholder(lable: viewModel.formattedTimeFrom,
                                    isExpanded: viewModel.timeFromIsExtended) {
                    viewModel.timeFromIsExtended.toggle()
                    viewModel.timeToIsExtended = false
                }
                
                if viewModel.timeFromIsExtended {
                    TimeMenu(availableTime: table.availableSlots,
                             action: { time in
                        viewModel.timeFrom = time
                        viewModel.timeFromIsExtended = false
                    })
                }
            }
            
            VStack(alignment: .leading, spacing: UI.dropdownSpacing) {
                Text("To")
                TimeMenuPlaceholder(lable: viewModel.timeTo,
                                    isExpanded: viewModel.timeToIsExtended) {
                    viewModel.timeToIsExtended.toggle()
                    viewModel.timeFromIsExtended = false
                }
                
                if viewModel.timeToIsExtended {
                    //TODO: - No requirements here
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
        
        Spacer()
        
        ConfirmationButton(title: "Make a Reservation") {
            Task {
                let response = try await viewModel.makeReservation()
                
                let parameters = ReservationParameters(table: table,
                                                       date: viewModel.date,
                                                       guestCount: viewModel.guestCount,
                                                       timeFrom: viewModel.timeFrom)
                
                viewModel.coordinator.presentSheet(.reservationSuccess(bookingResponse: response,
                                                                       reservationParameters: parameters))
            }
        }
    }
}

#Preview {
    NavigationStack {
        ReservationScreen(viewModel: BookTableViewModel(bookingManager: MOCK_BookingManager(),
                                                        coordinator: AppCoordinator(), table: TableAvailability(locationId: "loc-1",
                                                                                                                locationAddress: "48 Rustaveli Avenue",
                                                                                                                tableNumber: 2,
                                                                                                                capacity: 2,
                                                                                                                availableSlots: [""]),
                                                        date: "March 14, 2026",
                                                        guestCount: 2,
                                                        timeFrom: "12:00"),
                          table: TableAvailability(locationId: "loc-1",
                                                   locationAddress: "48 Rustaveli Avenue",
                                                   tableNumber: 2,
                                                   capacity: 3,
                                                   availableSlots: [""]))
    }
}
