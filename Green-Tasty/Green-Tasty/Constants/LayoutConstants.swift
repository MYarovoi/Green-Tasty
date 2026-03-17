//
//  LayoutConstants.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

struct LayoutConstants {
    static let fontSize: CGFloat = 14
    static let bigFontSize: CGFloat = 16
    static let buttonHeight: CGFloat = 48
    static let buttonCornerRadius: CGFloat = 8
    static let buttonBorderLineWidth: CGFloat = 1
    static let cellImageSize: CGFloat = 24
    static let dropdownSpacing: CGFloat = 8
    
    enum ConfirmationButton {
        static let buttonWidth: CGFloat = 370
    }
    
    enum TimeSlotCell {
        static let imageSize: CGFloat = 16
    }
    
    enum GuestsPickerButton {
        static let frameWidth: CGFloat = 40
        static let frameHeight: CGFloat = 32
    }
    
    enum GuestsPicker {
        static let spacing: CGFloat = 16
        static let frameHeight: CGFloat = 48
    }
    
    enum TimePicker {
        static let frameHeight: CGFloat = 120
    }
    
    enum DropdownAddressMenu {
        static let frameHeight: CGFloat = 32
    }
    
    enum AvailableTablesCell {
        static let topStackSpacing: CGFloat = 16
        static let bottomStackSpacing: CGFloat = 12
        static let imageHeight: CGFloat = 148
        static let imageWidth: CGFloat = 370
        static let pointerSize: CGFloat = 16
        static let numberOfRows: Int = 4
        static let cornerRadius: CGFloat = 16
    }
    
    enum StartBookingScreen {
        static let spacing: CGFloat = 22
        static let titleFontSize: CGFloat = 32
    }
    
    enum ReservationScreen {
        static let spacing: CGFloat = 4
        static let stackSpacing: CGFloat = 12
    }
    
    enum ConfirmationScreen {
        static let imageSize: CGFloat = 48
    }
}
