//
//  AvailableTablesVeiw.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct AvailableTablesVeiw: View {
    let viewModel: BookingViewModel
    
    var body: some View {
            VStack(alignment: .leading) {
                Text("^[\(viewModel.availableTables.count) table](inflect: true) available")
                
                content
            }
            .frame(maxWidth: .infinity)
            .padding()
        .background(Color("NeutralNeutral 100"))
    }
}

//MARK: - Private UI components
private extension AvailableTablesVeiw {
    @ViewBuilder
    var content: some View {
        if viewModel.availableTables.isEmpty {
            Image(systemName: "text.page.slash")
                .resizable()
                .scaledToFit()
                .foregroundStyle(Color("NeutralNeutral 200").opacity(0.7))
                .padding()
        } else {
            ForEach(viewModel.availableTables, id: \.self) { table in
                AvailableTablesCell(viewModel: viewModel, tableNumer: table.tableNumber, tableCapacity: table.capacity, restaurantAdress: table.locationAddress)
                    .padding(.bottom)
            }
        }
    }
}

#Preview {
    AvailableTablesVeiw(viewModel: BookingViewModel(restaurantManager: MOCK_RestaurantManager()))
}
