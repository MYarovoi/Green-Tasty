//
//  ReservationCardView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 09.04.2026.
//

import SwiftUI

struct ReservationCardView: View {
    private typealias UI = LayoutConstants.Reservations

    let reservation: ReservationItem
    let onEditTapped: () -> Void
    let onDeleteTapped: () -> Void
    let onLeaveFeedbackTapped: () -> Void
    let preOrderTapped: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: UI.cardContentSpacing) {
            Button {
                preOrderTapped()
            } label: {
                VStack(alignment: .leading) {
                    header
                    reservationInfo
                }
            }
            
            actionButtons
        }
        .padding(UI.cardPadding)
        .background(Color("NeutralNeutral 0"))
        .clipShape(RoundedRectangle(cornerRadius: UI.cardCornerRadius))
        .overlay {
            RoundedRectangle(cornerRadius: UI.cardCornerRadius)
                .stroke(Color("NeutralNeutral 200"), lineWidth: UI.cardBorderWidth)
        }
    }
}

private extension ReservationCardView {
    private var header: some View {
        HStack(alignment: .top) {
            statusBadge

            Spacer()

            if reservation.canBeDeleted {
                Button {
                    onDeleteTapped()
                } label: {
                    Image("Trash")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(Color("NeutralNeutral 900"))
                        .frame(width: UI.deleteIconSize, height: UI.deleteIconSize)
                }
            }
        }
    }

    private var statusBadge: some View {
        Text(reservation.displayStatus.badgeTitle)
            .font(.custom("Poppins-Regular", size: LayoutConstants.captionFontSize))
            .foregroundStyle(reservation.displayStatus.badgeTextColor)
            .padding(.horizontal, UI.badgeHorizontalPadding)
            .padding(.vertical, UI.badgeVerticalPadding)
            .background(reservation.displayStatus.badgeBackgroundColor)
            .clipShape(Capsule())
    }

    private var reservationInfo: some View {
        VStack(alignment: .leading, spacing: UI.infoSpacing) {
            reservationInfoRow(
                imageName: "location-icon",
                title: reservation.locationAddress ?? "Unknown location"
            )

            reservationInfoRow(
                imageName: "Calendar_booking",
                title: reservation.formattedDate
            )

            reservationInfoRow(
                imageName: "Clock_booking",
                title: reservation.formattedTime
            )

            reservationInfoRow(
                imageName: "People_booking",
                title: reservation.guestsText
            )

            reservationInfoRow(
                imageName: "Table_booking",
                title: reservation.tableText
            )
        }
    }

    private func reservationInfoRow(imageName: String, title: String) -> some View {
        HStack(spacing: UI.infoRowSpacing) {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: UI.infoIconSize, height: UI.infoIconSize)

            Text(title)
                .font(.custom("Poppins-Regular", size: LayoutConstants.bigFontSize))
                .foregroundStyle(Color("NeutralNeutral 900"))
        }
    }

    @ViewBuilder
    private var actionButtons: some View {
        VStack(spacing: UI.buttonsSpacing) {
            if reservation.shouldShowEditButton {
                CancelButton(title: "Edit") {
                    onEditTapped()
                }
                .frame(maxWidth: .infinity, alignment: .center)
            }

            if reservation.shouldShowLeaveFeedbackButton {
                CancelButton(title: reservation.feedbackButtonTitle) {
                    onLeaveFeedbackTapped()
                }
                .frame(maxWidth: .infinity, alignment: .center)
            }
        }
    }
}

private extension ReservationStatus {
    var badgeBackgroundColor: Color {
        switch self {
        case .reserved:
            return Color("Orange100")
        case .inProgress:
            return Color("Blue100")
        case .finished:
            return Color("GreenGreen 100")
        case .canceled:
            return Color("Red100")
        }
    }

    var badgeTextColor: Color {
        switch self {
        case .reserved:
            return Color("Orange400")
        case .inProgress:
            return Color("Blue400")
        case .finished:
            return Color("Green400")
        case .canceled:
            return Color("Red400")
        }
    }
}

#Preview {
    ReservationCardView(reservation: ReservationItem(reservationId: "1",
                                                     locationId: "loc-1",
                                                     tableNumber: 2,
                                                     date: "03-05-2026",
                                                     timeFrom: "13:00",
                                                     timeTo: "14:00",
                                                     guestsNumber: 2,
                                                     status: "Ready",
                                                     locationAddress: "Kyiv, Ukraine",
                                                     feedbackSecretCode: nil,
                                                     serviceFeedbackId: nil,
                                                     cuisineFeedbackId: nil),
                        onEditTapped: { },
                        onDeleteTapped: { },
                        onLeaveFeedbackTapped: { },
                        preOrderTapped: { })
}
