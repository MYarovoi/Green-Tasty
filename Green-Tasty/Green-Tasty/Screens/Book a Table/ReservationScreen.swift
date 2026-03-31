//
//  ReservationScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 13.03.2026.
//

import SwiftUI

struct ReservationScreen: View {
    private typealias UI = LayoutConstants
    
    @Environment(SessionManager.self) private var sessionManager
    @State var viewModel: BookTableViewModel
    
    var body: some View {
        screen
    }
}

//MARK: - Private UI components
private extension ReservationScreen {
    private var header: some View {
        Header(title: "Make a Reservation", action: {
            viewModel.dismissLoginRequiredBanner()
            viewModel.coordinator.dismissSheet()
        })
        .padding(.bottom)
    }
    
    @ViewBuilder
    private var textInfo: some View {
        Text("You are making a reservation at \(Text(viewModel.table.locationAddress).fontWeight(.semibold)), \(Text("Table \(viewModel.table.tableNumber)").fontWeight(.semibold)), for \(Text(viewModel.parameters.date).fontWeight(.semibold))")
            .font(.custom("Poppins-Light", size: UI.fontSize))
        
        Text("Guests")
            .font(.custom("Poppins-Medium", size: UI.bigFontSize))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding(.top)
        
        VStack(alignment: .leading, spacing: UI.elementSpacing) {
            Text("Please specify the number of guests.")
            Text("Table seating capacity: \(viewModel.table.capacity) people")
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
                TimeMenuPlaceholder(lable: viewModel.parameters.timeFrom,
                                    isExpanded: viewModel.timeFromIsExtended) {
                    viewModel.timeFromIsExtended.toggle()
                }
                
                if viewModel.timeFromIsExtended {
                    TimeMenu(availableTime: viewModel.table.availableSlots,
                             action: { time in
                        viewModel.timeFrom = time
                        viewModel.timeFromIsExtended = false
                    })
                }
            }
            
            VStack(alignment: .leading, spacing: UI.elementSpacing) {
                Text("To")
                TimeMenuPlaceholder(lable: viewModel.parameters.timeTo,
                                    isExpanded: false) {
                }
                                    .overlay {
                                        RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                                            .fill(Color("NeutralNeutral 400").opacity(0.2)) // ✅
                                    }
            }
        }
    }
    
    @ViewBuilder
    private var screen: some View {
        ScrollView {
            VStack(alignment: .leading) {
                header
                
                if viewModel.showsLoginRequiredBanner {
                    AuthNotificationBanner(
                        title: "Login required",
                        message: "To book a table, please log in to your account.",
                        backgroundColor: Color("Orange100"),
                        borderColor: Color("Orange400"),
                        showsIcon: false,
                        actionTitle: "Log in",
                        onAction: {
                            viewModel.loginFromBannerTapped()
                        },
                        onClose: {
                            viewModel.dismissLoginRequiredBanner()
                        }
                    )
                    .padding(.bottom)
                }
                
                textInfo
                dropdown
            }
            .padding()
        }
        .background(Color("NeutralNeutral 100"))
        .scrollIndicators(.hidden)
        
        Spacer()
        
        ConfirmationButton(title: "Make a Reservation") {
            guard sessionManager.isAuthorized else {
                viewModel.showLoginRequiredBanner()
                return
            }
            
            Task {
                try await viewModel.makeReservation()
            }
        }
    }
}

#Preview {
    NavigationStack {
        ReservationScreen(viewModel: BookTableViewModel(
            bookingManager: MOCK_BookingManager(),
            coordinator: AppCoordinator(),
            parameters: ReservationParameters(
                table: TableAvailability(
                    locationId: "loc-1",
                    locationAddress: "48 Rustaveli Avenue",
                    tableNumber: 2,
                    capacity: 4,
                    availableSlots: ["12:00", "13:00", "14:00"]
                ),
                date: "2026-03-14",
                guestsNumber: 2,
                timeFrom: "12:00"
            )
        ))
    }
    .environment(SessionManager(tokenStorage: TokenStorage()))
}
