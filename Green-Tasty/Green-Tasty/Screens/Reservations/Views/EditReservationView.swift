//
//  EditReservationView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 10.04.2026.
//

import SwiftUI

struct EditReservationView: View {
    private typealias UI = LayoutConstants
    
    @State private var viewModel: EditReservationViewModel
    
    init(
        reservation: ReservationItem,
        restaurantManager: RestaurantManagerProtocol,
        onSave: @escaping (ReservationItem) -> Void,
        onClose: @escaping () -> Void
    ) {
        _viewModel = State(
            initialValue: EditReservationViewModel(
                reservation: reservation,
                restaurantManager: restaurantManager,
                onSave: onSave,
                onClose: onClose
            )
        )
    }
    
    var body: some View {
        screen
            .task {
                await viewModel.onAppear()
            }
    }
}

private extension EditReservationView {
    private var header: some View {
        Header(title: "Edit Reservation") {
            viewModel.close()
        }
        .padding(.bottom)
    }
    
    @ViewBuilder
    private var textInfo: some View {
        Text("You are editing a reservation at \(Text(viewModel.reservation.locationAddress ?? "Unknown location").fontWeight(.semibold)), \(Text("Table \(viewModel.reservation.tableNumber)").fontWeight(.semibold)), for \(Text(viewModel.reservation.formattedDate).fontWeight(.semibold))")
            .font(.custom("Poppins-Light", size: UI.fontSize))
        
        Text("Guests")
            .font(.custom("Poppins-Medium", size: UI.bigFontSize))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding(.top)
        
        VStack(alignment: .leading, spacing: UI.elementSpacing) {
            Text("Please specify the number of guests.")
            
            if viewModel.isLoadingCapacity {
                Text("Loading table seating capacity...")
            } else {
                Text("Table seating capacity: \(viewModel.maxGuests) people")
            }
        }
        .font(.custom("Poppins-Light", size: UI.fontSize))
        
        GuestsPicker(viewModel: viewModel, fieldConfig: .bookTable)
        
        VStack(alignment: .leading, spacing: UI.elementSpacing) {
            Text("Time")
                .font(.custom("Poppins-Medium", size: UI.bigFontSize))
                .foregroundStyle(Color("NeutralNeutral 900"))
            
            Text("Please choose your preferred time from the dropdowns below")
                .font(.custom("Poppins-Light", size: UI.fontSize))
        }
        .padding(.vertical)
    }
    
    private var dropdown: some View {
        VStack(spacing: UI.ReservationScreen.stackSpacing) {
            VStack(alignment: .leading, spacing: UI.ReservationScreen.spacing) {
                Text("From")
                
                TimeMenuPlaceholder(
                    lable: viewModel.timeFrom.toReservationDisplayTime(),
                    isExpanded: viewModel.timeFromIsExtended
                ) {
                    viewModel.timeFromIsExtended.toggle()
                }
                
                if viewModel.timeFromIsExtended {
                    TimeMenu(availableTime: viewModel.availableTime) { time in
                        viewModel.timeFrom = time
                        viewModel.timeFromIsExtended = false
                    }
                }
            }
            
            VStack(alignment: .leading, spacing: UI.elementSpacing) {
                Text("To")
                
                TimeMenuPlaceholder(
                    lable: viewModel.timeTo.toReservationDisplayTime(),
                    isExpanded: viewModel.timeToIsExtended
                ) {
                    viewModel.timeToIsExtended.toggle()
                }
                
                if viewModel.timeToIsExtended {
                    TimeMenu(availableTime: viewModel.availableTime) { time in
                        viewModel.timeTo = time
                        viewModel.timeToIsExtended = false
                    }
                }
            }
        }
    }
    
    private var screen: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading) {
                    header
                    textInfo
                    dropdown
                }
                .padding()
            }
            .background(Color("NeutralNeutral 100"))
            .scrollIndicators(.hidden)
            
            ConfirmationButton(title: "Save Changes") {
                viewModel.saveChanges()
            }
            .padding()
            .background(Color("NeutralNeutral 100"))
        }
    }
}
