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
        ScrollView {
            VStack(alignment: .leading) {
                //TODO: - ADD Plural Rules
                Text("\(viewModel.availableTables.count) tables available")
                
                ForEach(viewModel.availableTables, id: \.self) { table in
                    AvailableTablesCell(viewModel: viewModel, tableNumer: table.tableNumber, tableCapacity: table.capacity)
                }
            }
            .padding()
        }
        .scrollIndicators(.hidden)
        .background(Color("NeutralNeutral 100"))
    }
}

#Preview {
    AvailableTablesVeiw(viewModel: BookingViewModel(restaurantManager: MOCK_RestaurantManager()))
}
