//
//  StartBookingScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct StartBookingScreen: View {
    var body: some View {
        VStack {
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Text("Book a Table")
                    .foregroundStyle(Color("Green200"))
                    .font(.custom("Poppins-Regular", size: 32))
                    .fontWeight(.medium)
            }
        }
        .background {
            Image("bookingScreenBackground")
                .resizable()
                .scaledToFill()
                .overlay(Color("BookingBackground").opacity(0.8))
        }
        .ignoresSafeArea()
    }
}

#Preview {
    NavigationStack {
        StartBookingScreen()
    }
}
