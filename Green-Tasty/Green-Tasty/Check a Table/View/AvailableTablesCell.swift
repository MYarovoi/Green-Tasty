//
//  AvailableTablesCell.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 11.03.2026.
//

import SwiftUI

struct AvailableTablesCell: View {
    private typealias UI = LayoutConstants.AvailableTablesCell
    
    let viewModel: CheckTablesViewModel
    let table: TableAvailability
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension AvailableTablesCell {
    var screen: some View {
        VStack {
            if let selectedRestaurant = viewModel.selectedRestaurant {
//                imageSection(restaurant: selectedRestaurant)
                
                infoSection
            }
        }
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: UI.cornerRadius))
    }
    
    var availableTableSection: some View {
        VStack(alignment: .leading, spacing: UI.bottomStackSpacing) {
            Text("^[\(viewModel.availableTables.flatMap { $0.availableSlots }.count) slot](inflect: true) available for \(viewModel.selectedDate.formatted(.dateTime.month(.abbreviated).day().year().locale(Locale(identifier: "en_US")))):")
            
            ForEach(viewModel.isExpandedMoreButton ? viewModel.slotPairs : Array(viewModel.slotPairs.prefix(UI.numberOfRows)), id: \.0) { start, end in
                TimeSlotCell(viewModel: viewModel, startTime: start, endTime: end, table: table)
            }
            
            if viewModel.slotPairs.count > UI.numberOfRows {
                LoadMoreButton(viewModel: viewModel)
            }
        }
    }
    
    var infoSection: some View {
        VStack(alignment: .leading, spacing: UI.topStackSpacing) {
            HStack {
                Image("Location")
                    .renderingMode(.template)
                    .resizable()
                    .frame(width: UI.pointerSize, height: UI.pointerSize)
                    .foregroundStyle(Color("Green200"))
                
                Text(table.locationAddress)
                
                Spacer()
                
                Text("Table \(table.tableNumber)")
            }
            
            Text("Table seating capacity: \(table.capacity) people")
            
            availableTableSection
        }
        .padding()
    }
    
    func imageSection(restaurant: Restaurant) -> some View {
        AsyncImage(url: URL(string: restaurant.imageUrl)) { phase in
            switch phase {
            case .empty:
                ProgressView()
                
            case .success(let image):
                image
                    .resizable()
                    .frame(width: UI.imageWidth, height: UI.imageHeight)
                
            case .failure:
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(Color.gray.opacity(0.8))
                
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview {
    AvailableTablesCell(viewModel: CheckTablesViewModel(restaurantManager: MOCK_RestaurantManager(), coordinator: AppCoordinator()), table: TableAvailability(locationId: "loc-1",
                                                                                                                                                              locationAddress: "48 Rustaveli Avenue",
                                                                                                                                                              tableNumber: 2,
                                                                                                                                                              capacity: 3,
                                                                                                                                                              availableSlots: [""]))
}
