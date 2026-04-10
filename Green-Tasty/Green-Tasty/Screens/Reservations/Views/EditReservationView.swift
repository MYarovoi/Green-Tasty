//
//  EditReservationView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 10.04.2026.
//

import SwiftUI
import Observation

@Observable
final class EditReservationViewModel {
    let reservation: ReservationItem
    
    var timeFrom: String
    var timeTo: String
    
    var timeFromIsExtended: Bool = false
    var timeToIsExtended: Bool = false
    
    let availableTime: [String]
    let maxGuests: Int
    
    private var guestCountValue: Int
    
    init(reservation: ReservationItem) {
        self.reservation = reservation
        self.timeFrom = reservation.timeFrom
        self.timeTo = reservation.timeTo
        self.guestCountValue = reservation.guestsNumber
        self.maxGuests = max(reservation.guestsNumber, 1)
        
        self.availableTime = Array(
            Set([
                reservation.timeFrom,
                reservation.timeTo,
                "12:00", "13:00", "14:00", "15:00", "16:00", "17:00", "18:00", "19:00"
            ])
        ).sorted()
    }
    
    var updatedReservation: ReservationItem {
        ReservationItem(
            reservationId: reservation.reservationId,
            locationId: reservation.locationId,
            tableNumber: reservation.tableNumber,
            date: reservation.date,
            timeFrom: timeFrom,
            timeTo: timeTo,
            guestsNumber: guestCountValue,
            status: reservation.status,
            locationAddress: reservation.locationAddress,
            feedbackSecretCode: reservation.feedbackSecretCode,
            serviceFeedbackId: reservation.serviceFeedbackId,
            cuisineFeedbackId: reservation.cuisineFeedbackId
        )
    }
}

extension EditReservationViewModel: GuestsPickerProtocol {
    var guestsString: String {
        get { String(guestCountValue) }
        set {
            if let value = Int(newValue) {
                guestCountValue = min(maxGuests, max(1, value))
            }
        }
    }
    
    func incrementGuestCount() {
        if guestCountValue < maxGuests {
            guestCountValue += 1
        }
    }
    
    func decrementGuestCount() {
        guard guestCountValue > 1 else { return }
        guestCountValue -= 1
    }
}

struct EditReservationView: View {
    private typealias UI = LayoutConstants
    
    @State var viewModel: EditReservationViewModel
    
    let onSave: (ReservationItem) -> Void
    let onClose: () -> Void
    
    var body: some View {
        screen
    }
}

private extension EditReservationView {
    private var header: some View {
        Header(title: "Edit Reservation") {
            onClose()
        }
        .padding(.bottom)
    }
    
    @ViewBuilder
    private var textInfo: some View {
        Text("You are editing a reservation at \(Text(viewModel.reservation.locationAddress ?? "").fontWeight(.semibold)), \(Text("Table \(viewModel.reservation.tableNumber)").fontWeight(.semibold)), for \(Text(viewModel.reservation.formattedDate).fontWeight(.semibold))")
            .font(.custom("Poppins-Light", size: UI.fontSize))
        
        Text("Guests")
            .font(.custom("Poppins-Medium", size: UI.bigFontSize))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding(.top)
        
        VStack(alignment: .leading, spacing: UI.elementSpacing) {
            Text("Please specify the number of guests.")
            Text("Table seating capacity: \(viewModel.maxGuests) people")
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
    
    @ViewBuilder
    private var screen: some View {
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
        
        Spacer()
        
        ConfirmationButton(title: "Save Changes") {
            guard viewModel.timeFrom < viewModel.timeTo else { return }
            onSave(viewModel.updatedReservation)
        }
    }
}
