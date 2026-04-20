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
        screen
            .onAppear {
                Task {
                    await viewModel.onAppear()
                }
            }
            .onChange(of: viewModel.coordinator.sheet) { _, newValue in
                guard newValue == nil else { return }

                Task {
                    await viewModel.fetchReservations()
                }
            }
            .alert(
                "Delete Reservation",
                isPresented: Binding(
                    get: { viewModel.reservationToDelete != nil},
                    set: { _ in }
                ),
                presenting: viewModel.reservationToDelete
            ) { reservation in
                Button("Cancel", role: .cancel) {
                    viewModel.dismissDeleteAlert()
                }
                
                Button("Delete", role: .destructive) {
                    Task {
                        await viewModel.confirmDeleteTapped(for: reservation)
                    }
                }
            } message: { _ in
                Text("Are you sure you want to delete your reservation?")
            }
            .sheet(
                item: Binding(
                    get: { viewModel.reservationToEdit },
                    set: { newValue in
                        viewModel.reservationToEdit = newValue
                    }
                )
            ) { reservation in
                EditReservationView(
                    reservation: reservation,
                    restaurantManager: viewModel.restaurantManager,
                    onSave: { updatedReservation in
                        Task {
                            await viewModel.saveEditedReservation(updatedReservation)
                        }
                    },
                    onClose: {
                        viewModel.reservationToEdit = nil
                    }
                )
            }
    }
}

private extension ReservationsView {
    private var screen: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: UI.screenSpacing) {
                header
                
                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, minHeight: UI.loaderHeight)
                } else if viewModel.reservations.isEmpty {
                    emptyState
                } else {
                    reservationsList
                }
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
    
    private var reservationsList: some View {
        VStack(spacing: UI.cardSpacing) {
            ForEach(viewModel.reservations, id: \.reservationId) { reservation in
                ReservationCardView(
                    reservation: reservation,
                    onEditTapped: {
                        viewModel.editTapped(for: reservation)
                    },
                    onDeleteTapped: {
                        viewModel.deleteTapped(for: reservation)
                    },
                    onLeaveFeedbackTapped: {
                        viewModel.leaveFeedbackTapped(for: reservation)
                    }
                )
            }
        }
    }
    
    private var emptyState: some View {
        VStack(spacing: UI.emptyStateSpacing) {
            Spacer(minLength: UI.emptyStateTopSpacing)
            
            Image("reservation-empty")
                .resizable()
                .scaledToFit()
                .frame(width: UI.emptyImageSize, height: UI.emptyImageSize)
            
            VStack(spacing: UI.emptyStateTextSpacing) {
                Text("No Reservations")
                    .font(.custom("Poppins-Medium", size: LayoutConstants.mainScreenTitle))
                    .foregroundStyle(Color("NeutralNeutral 900"))
                
                Text("Looks like you haven’t made any reservations yet.")
                    .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                    .foregroundStyle(Color("Neutral600"))
                    .multilineTextAlignment(.center)
            }
            
            ConfirmationButton(title: "Book a Table") {
                // TODO
            }
            .frame(maxWidth: .infinity, alignment: .center)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, UI.emptyStateContainerTopPadding)
    }
}

#Preview {
    ReservationsView(
        viewModel: ReservationsViewModel(
            coordinator: AppCoordinator(),
            reservationsManager: MOCK_ReservationsManager(),
            restaurantManager: MOCK_RestaurantManager(),
            feedbackManager: MOCK_FeedbackManager()
        )
    )
}
