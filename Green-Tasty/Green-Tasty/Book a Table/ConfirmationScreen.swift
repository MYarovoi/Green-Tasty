//
//  ConfirmationScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 13.03.2026.
//

import SwiftUI

struct ConfirmationScreen: View {
    private typealias UI = LayoutConstants
    let bookingResponse: BookingResponse
    let tableNumber: String
    
    var bookingInterval: String {
        guard let startDate = bookingResponse.timeSlot.toDate() else {
            return ""
        }
        
        let endDate = Calendar.current.date(byAdding: .minute, value: 90, to: startDate) ?? startDate
        
        return "\(startDate.toString) - \(endDate.toString)"
    }
    
    var body: some View {
        VStack {
            Header(title: "Reservation Confirmed") {
                //TODO: - ADD CLOSE ACTION
            }
            
            VStack {
                Image("Logo")
                    .resizable()
                    .frame(width: 48, height: 48)
                
                Text("Green & Tasty")
            }
            .padding(.vertical)
            
            HStack {
                Image("Location")
                    .renderingMode(.template)
                    .foregroundStyle(Color("Green200"))
                
                Text(bookingResponse.locationAddress)
                    .font(.custom("Poppins-Medium", size: 14))
            }
            .padding(.bottom)
            
            VStack(alignment: .leading, spacing: 8) {
                ConfirmationCell(imageName: "Calendar_booking", title: bookingResponse.date)
                ConfirmationCell(imageName: "Clock_booking", title: bookingInterval)
                ConfirmationCell(imageName: "People_booking", title: "\(bookingResponse.guestsNumber) people")
                ConfirmationCell(imageName: "Table", title: "Table #\(tableNumber)")
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color("NeutralNeutral 0"))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            Text("If you need to modify or cancel your reservation, you can do so up to 30 min. before the reservation time.")
                .font(.custom("Poppins-Light", size: 14))
                .padding(.vertical)
            
            Spacer()
            
            VStack(spacing: 8) {
                ConfirmationButton(title: "Edit Reservation") {
                    //TODO: - ADD ACTION
                }
                
                CancelButton(title: "Cancel Reservation") {
                    //TODO: - ADD ACTION
                }
            }
        }
        .padding(.horizontal)
        .background(Color("NeutralNeutral 100"))
    }
}

#Preview {
    ConfirmationScreen(bookingResponse: BookingResponse(id: "1",
                                                        status: "",
                                                        locationAddress: "48 Rustaveli Avenue",
                                                        date: "Oct 14, 2024",
                                                        timeSlot: "12:15",
                                                        preOrder: "",
                                                        guestsNumber: "2",
                                                        feedbackId: ""),
                       tableNumber: "3")
}
