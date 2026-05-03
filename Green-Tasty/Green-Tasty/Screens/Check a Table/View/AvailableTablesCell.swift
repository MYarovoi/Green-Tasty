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
    private var tableSlotPairs: [TimeSlot] {
        viewModel.getTimeSlots(for: table)
    }

    var body: some View {
        screen
    }
}

// MARK: - Private UI components
private extension AvailableTablesCell {
    var screen: some View {
        VStack {
                imageSection()
                infoSection
        }
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: UI.cornerRadius))
    }

    var availableTableSection: some View {
        VStack(alignment: .leading, spacing: UI.bottomStackSpacing) {
            Text("^[\(table.availableSlots.count) slot](inflect: true) available for \(viewModel.selectedDate.formatted(.dateTime.month(.abbreviated).day().year().locale(Locale(identifier: "en_US")))):")

            ForEach(viewModel.isTableExpanded(table) ? tableSlotPairs : Array(tableSlotPairs.prefix(UI.numberOfRows))) { slot in
                TimeSlotCell(viewModel: viewModel, startTime: slot.startTime, endTime: slot.endTime, table: table)
            }

            if tableSlotPairs.count > UI.numberOfRows {
                LoadMoreButton(viewModel: viewModel, table: table)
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

    func imageSection() -> some View {
        AsyncImage(url: URL(string: "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4")) { phase in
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
    AvailableTablesCell(viewModel: CheckTablesViewModel(restaurantManager: MockRestaurantManager(), coordinator: AppCoordinator()), table: TableAvailability(locationId: "loc-1",
                                                                                                                                                              locationAddress: "48 Rustaveli Avenue",
                                                                                                                                                              tableNumber: 2,
                                                                                                                                                              capacity: 3,
                                                                                                                                                              availableSlots: ["10:00", "11:00", "12:00"]))
}
