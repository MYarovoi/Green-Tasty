//
//  AvailableTablesVeiw.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import SwiftUI

struct AvailableTablesVeiw: View {
    let viewModel: CheckTablesViewModel
    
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
    private var content: some View {
        Group {
            if viewModel.availableTables.isEmpty {
                Image(systemName: "text.page.slash")
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(Color("NeutralNeutral 200").opacity(0.7))
                    .padding()
            } else {
                ForEach(viewModel.availableTables, id: \.self) { table in
                    AvailableTablesCell(viewModel: viewModel, tableNumer: table.tableNumber, tableCapacity: table.capacity)
                }
            }
        }
    }
}

#Preview {
    AvailableTablesVeiw(viewModel: CheckTablesViewModel(restaurantManager: MOCK_RestaurantManager()))
}
