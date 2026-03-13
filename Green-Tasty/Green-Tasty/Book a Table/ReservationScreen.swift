//
//  ReservationScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 13.03.2026.
//

import SwiftUI

struct ReservationScreen: View {
    private typealias UI = LayoutConstants
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("You are making a reservation at 48 Rustaveli Avenue, Table 1, for March 14, 2026 ")
            
            VStack(alignment: .leading) {
                Text("Guests")
                Text("Please specify the number of guests.")
                Text("Table seating capacity: 4 people")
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
        ReservationScreen()
    }
}
