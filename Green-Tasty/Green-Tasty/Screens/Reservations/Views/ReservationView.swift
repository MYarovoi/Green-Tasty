//
//  ReservationView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 06.04.2026.
//

import SwiftUI

struct ReservationsView: View {
    private typealias UI = LayoutConstants.Reservations
    
    @State var viewModel: ReservationsViewModel
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: UI.screenSpacing) {
                header
                                
                CancelButton(title: "Leave Feedback") {
                    viewModel.leaveFeedbackTapped()
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.horizontal, UI.cardHorizontalInset)
            }
            .padding(.horizontal, UI.horizontalPadding)
            .padding(.top, UI.topPadding)
            .padding(.bottom, UI.bottomPadding)
        }
        .background(Color("NeutralNeutral 100").ignoresSafeArea())
    }
    
    private var header: some View {
        Text("Reservations")
            .font(.custom("Poppins-Regular", size: LayoutConstants.titleFontSize))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding(.leading, UI.headerLeadingPadding)
    }
}

#Preview {
    ReservationsView(
        viewModel: ReservationsViewModel(
            coordinator: AppCoordinator()
        )
    )
}
