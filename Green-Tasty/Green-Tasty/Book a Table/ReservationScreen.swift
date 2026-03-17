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
                HStack {
                    Spacer()
                    
                    Text("Make a Reservation")
                        .foregroundStyle(Color("VibrantPrimary"))
                        .font(.system(size: 17))
                        .fontWeight(.semibold)
                    
                    Spacer()
                    
                    CloseButton {
                        //TODO: - ADD ACTION
                    }
                }
                .padding(.bottom)
                
                //TODO: - Change
                Text("You are making a reservation at \(Text(restaurantAdress).fontWeight(.semibold)), \(Text(tableNumber).fontWeight(.semibold)), for \(Text(date).fontWeight(.semibold))")
                
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Guests")
                        .font(.custom("Poppins-Regular", size: 16))
                    //TODO: - font weight
                        .foregroundStyle(Color("NeutralNeutral 900"))
                    
                    Text("Please specify the number of guests.")
                    Text("Table seating capacity: 4 people")
                }
                .padding(.vertical)
                
                GuestsPicker(viewModel: viewModel, fieldConfig: .bookTable)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Time")
                    
                    Text("Please choose your preferred time from the dropdowns below")
                }
                .padding(.vertical)
                
                
                VStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("From")
                        //TODO: - ADD EXTENSION
                        TimeMenuPlaceholder(lable: viewModel.timeFrom.formatted(.dateTime.hour(.defaultDigits(amPM: .abbreviated)).minute().locale(Locale(identifier: "en_US"))),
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
                        TimeMenuPlaceholder(lable: viewModel.timeTo.formatted(.dateTime.hour(.defaultDigits(amPM: .abbreviated)).minute().locale(Locale(identifier: "en_US"))),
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
                                                        timeFrom: Date()),
                          restaurantAdress: "48 Rustaveli Avenue", tableNumber: "Table 2", date: "March 14, 2026", availabeSlots: ["14:00", "15:00", "18:00"])
    }
}
