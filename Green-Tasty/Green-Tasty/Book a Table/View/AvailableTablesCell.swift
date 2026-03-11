//
//  AvailableTablesCell.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 11.03.2026.
//

import SwiftUI

struct AvailableTablesCell: View {
    let viewModel: BookingViewModel
    
    let tableNumer: String
    let tableCapacity: String
    
    var body: some View {
        VStack {
            if let selectedRestaurant = viewModel.selectedRestaurant {
                AsyncImage(url: URL(string: selectedRestaurant.imageUrl)) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()

                    case .success(let image):
                        image
                            .resizable()
                            .frame(width: 370, height: 148)

                    case .failure:
                        Image(systemName: "photo")
                            .resizable()
                            .scaledToFit()
                            .foregroundStyle(Color.gray.opacity(0.8))

                    @unknown default:
                        EmptyView()
                    }
                }

                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Image("Location")
                            .renderingMode(.template)
                            .resizable()
                            .frame(width: 16, height: 16)
                            .foregroundStyle(Color("Green200"))
                        
                        Text(selectedRestaurant.address)
                        
                        Spacer()
                        
                        Text("Table " + tableNumer)
                    }
                    
                    Text("Table seating capacity: \(tableCapacity) people")
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("\(viewModel.availableTables.flatMap { $0.availableSlots }.count) slots available for \(viewModel.dateString):")
                        
                        ForEach(Array(viewModel.slotPairs.prefix(4)), id: \.0) { start, end in
                            TimeSlotCell(viewModel: viewModel, startTime: start, endTime: end)
                        }
                        
                        LoadMoreButton()
                    }
                }
                .padding()
            }
        }
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    AvailableTablesCell(viewModel: BookingViewModel(restaurantManager: MOCK_RestaurantManager()),
                        tableNumer: "1",
                        tableCapacity: "4")
}
