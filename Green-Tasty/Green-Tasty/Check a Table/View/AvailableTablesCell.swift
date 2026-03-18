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
    let tableNumber: String
    let tableCapacity: String
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension AvailableTablesCell {
    private var screen: some View {
        VStack {
            if let selectedRestaurant = viewModel.selectedRestaurant {
                imageSection(restaurant: selectedRestaurant)

                infoSection(restaurant: selectedRestaurant)
            }
        }
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: UI.cornerRadius))
    }
    
    private var availableTableSection: some View {
        VStack(alignment: .leading, spacing: UI.bottomStackSpacing) {
            Text("^[\(viewModel.availableTables.flatMap { $0.availableSlots }.count) slot](inflect: true) available for \(viewModel.selectedDate.formatted(.dateTime.month(.abbreviated).day().year().locale(Locale(identifier: "en_US")))):")
            
            if viewModel.isExpandedMoreButton {
                ForEach(Array(viewModel.slotPairs), id: \.0) { start, end in
                    TimeSlotCell(viewModel: viewModel, startTime: start, endTime: end, tableNumber: tableNumber)
                }
            } else {
                ForEach(Array(viewModel.slotPairs.prefix(UI.numberOfRows)), id: \.0) { start, end in
                    TimeSlotCell(viewModel: viewModel, startTime: start, endTime: end, tableNumber: tableNumber)
                }
            }
            
            if viewModel.slotPairs.count > UI.numberOfRows {
                LoadMoreButton(viewModel: viewModel)
            }
        }
    }
    
    private func infoSection(restaurant: Restaurant) -> some View {
        VStack(alignment: .leading, spacing: UI.topStackSpacing) {
            HStack {
                Image("Location")
                    .renderingMode(.template)
                    .resizable()
                    .frame(width: UI.pointerSize, height: UI.pointerSize)
                    .foregroundStyle(Color("Green200"))
                
                Text(restaurant.address)
                
                Spacer()
                
                Text("Table " + tableNumber)
            }
            
            Text("Table seating capacity: \(tableCapacity) people")
            
            availableTableSection
        }
        .padding()
    }
    
    private func imageSection(restaurant: Restaurant) -> some View {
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
    AvailableTablesCell(viewModel: CheckTablesViewModel(restaurantManager: MOCK_RestaurantManager(), coordinator: AppCoordinator()),
                        tableNumber: "1",
                        tableCapacity: "4")
}
