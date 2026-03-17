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
    
    let restaurantAdress: String
    let tableNumber: String
    let date: String
    let availabeSlots: [String]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Header(title: "Make a Reservation", action: {
                    //TODO: - ADD CLOSE ACTION
                })
                .padding(.bottom)
                
                Text("You are making a reservation at \(Text(restaurantAdress).fontWeight(.semibold)), \(Text(tableNumber).fontWeight(.semibold)), for \(Text(date).fontWeight(.semibold))")
                    .font(.custom("Poppins-Light", size: 14))
                
                Text("Guests")
                    .font(.custom("Poppins-Medium", size: 16))
                    .foregroundStyle(Color("NeutralNeutral 900"))
                    .padding(.top)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Please specify the number of guests.")
                    Text("Table seating capacity: 4 people")
                }
                .font(.custom("Poppins-Light", size: 14))
 
                
                GuestsPicker(viewModel: viewModel, fieldConfig: .bookTable)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Time")
                        .font(.custom("Poppins-Medium", size: 16))
                        .foregroundStyle(Color("NeutralNeutral 900"))
                    
                    Text("Please choose your preferred time from the dropdowns below")
                        .font(.custom("Poppins-Light", size: 14))
                }
                .padding(.vertical)
                
                
                VStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("From")
                        TimeMenuPlaceholder(lable: viewModel.formattedTimeFrom,
                                            isExpanded: viewModel.timeFromIsExtended) {
                            viewModel.timeFromIsExtended.toggle()
                            viewModel.timeToIsExtended = false
                        }
                        
                        if viewModel.timeFromIsExtended {
                            TimeMenu(availableTime: availabeSlots)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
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
            .padding(.horizontal)
        }
        .background(Color("NeutralNeutral 100"))
        .scrollIndicators(.hidden)
        
        Spacer()
        
        ConfirmationButton(title: "Make a Reservation") {
            Task {
                await viewModel.makeReservation()
            }
        }
    }
}

#Preview {
    NavigationStack {
        ReservationScreen(viewModel: BookTableViewModel(bookingManager: MOCK_BookingManager(),
                                                        restaurantId: "1",
                                                        tableNumber: "2",
                                                        date: "March 14, 2026",
                                                        guestCount: 2,
                                                        timeFrom: "12:00"),
                          restaurantAdress: "48 Rustaveli Avenue", tableNumber: "Table 2", date: "March 14, 2026", availabeSlots: ["14:00", "15:00", "18:00"])
    }
}
