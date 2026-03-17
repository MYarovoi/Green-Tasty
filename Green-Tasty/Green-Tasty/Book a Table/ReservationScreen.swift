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
        VStack(alignment: .leading) {
            Text("You are making a reservation at 48 Rustaveli Avenue, Table 1, for March 14, 2026 ")
            
            VStack(alignment: .leading) {
                Text("Guests")
                Text("Please specify the number of guests.")
                Text("Table seating capacity: 4 people")
            }
            
            GuestsPicker(viewModel: viewModel, fieldConfig: .bookTable)
            
            Text("Time")
            
            Text("Please choose your preferred time from the dropdowns below")
            
            VStack {
                Text("From")
                
            }
            
            VStack {
                Text("To")
                
            }
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Make a Reservation")
                    .foregroundStyle(Color("VibrantPrimary"))
                    .font(.system(size: 17))
                    .fontWeight(.semibold)
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                CloseButton {
                    //TODO: - ADD ACTION
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        ReservationScreen(viewModel: BookTableViewModel(guestCount: 3))
    }
}
