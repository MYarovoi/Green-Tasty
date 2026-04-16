//
//  LayoutConstants.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

struct LayoutConstants {
    static let captionFontSize: CGFloat = 12
    static let fontSize: CGFloat = 14
    static let bigFontSize: CGFloat = 16
    static let buttonHeight: CGFloat = 48
    static let buttonCornerRadius: CGFloat = 8
    static let buttonBorderLineWidth: CGFloat = 1
    static let cellImageSize: CGFloat = 24
    static let elementSpacing: CGFloat = 8
    static let titleFontSize: CGFloat = 32
    static let mainScreenTitle: CGFloat = 20
    static let dropdownSpacing: CGFloat = 8
    static let loaderSize: CGFloat = 200
    
    enum Authentication {
        static let horizontalPadding: CGFloat = 16
        static let verticalPadding: CGFloat = 20
        static let contentSpacing: CGFloat = 16
        static let headerSpacing: CGFloat = 12
        static let logoSize: CGFloat = 48
        static let headerTitleFontSize: CGFloat = 16
        static let buttonFontSize: CGFloat = 16
        static let buttonTopPadding: CGFloat = 8
        static let captionFontSize: CGFloat = 12
        static let accountRowSpacing: CGFloat = 4
        static let bannerPadding: CGFloat = 12
    }
    
    enum InputField {
        static let helperFontSize: CGFloat = 12
        static let verticalSpacing: CGFloat = 6
        static let horizontalPadding: CGFloat = 12
        static let fieldHeight: CGFloat = 44
        static let cornerRadius: CGFloat = 8
        static let borderOpacity: CGFloat = 0.3
        static let bulletSize: CGFloat = 6
        static let bulletTopPadding: CGFloat = 5
        static let rowSpacing: CGFloat = 4
    }
    
    enum Verification {
        static let descriptionSpacing: CGFloat = 8
        static let footerTopSpacing: CGFloat = 4
        static let resendRowSpacing: CGFloat = 4
    }
    
    enum Banner {
        static let cornerRadius: CGFloat = 8
        static let iconSize: CGFloat = 20
        static let closeIconSize: CGFloat = 16
        static let contentSpacing: CGFloat = 8
    }
    
    enum Captcha {
        static let cornerRadius: CGFloat = 8
        static let imageHeight: CGFloat = 80
        static let maxWidth: CGFloat = 190
        
        static let titleFontSize: CGFloat = 34
        static let letterSpacing: CGFloat = 2
        static let textRotation: Double = -4
        
        static let lineHeight: CGFloat = 4
        static let firstLineWidth: CGFloat = 120
        static let secondLineWidth: CGFloat = 95
        
        static let firstLineRotation: Double = -18
        static let secondLineRotation: Double = 14
        
        static let firstLineOffsetX: CGFloat = -8
        static let firstLineOffsetY: CGFloat = 2
        static let secondLineOffsetX: CGFloat = 14
        static let secondLineOffsetY: CGFloat = -6
        
        static let linesOpacity: CGFloat = 0.85
    }
    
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
    }
    
    enum ReservationScreen {
        static let spacing: CGFloat = 4
        static let stackSpacing: CGFloat = 12
    }
    
    enum ConfirmationScreen {
        static let imageSize: CGFloat = 48
    }
    
    enum DishCell {
        static let imageSize: CGFloat = 143
        static let cellWidth: CGFloat = 179
        static let dishNameHeight: CGFloat = 60
    }
    
    enum LocationCell {
        static let imageSize: CGFloat = 140
        static let cellHeight: CGFloat = 252
        static let cellSpacing: CGFloat = 14
        static let sectionSpacing: CGFloat = 8
    }
    
    enum ServiceSegmentedControl {
        static let spacing: CGFloat = 24
        static let lineFrame: CGFloat = 1
        static let offset: CGFloat = 8
    }
    
    enum ReviewCell {
        static let imageSize: CGFloat = 60
        static let spacing: CGFloat = 12
    }
    
    enum CustomerReview {
        static let filterPadding: CGFloat = 6
    }
    
    enum LocationsView {
        static let bottomPadding: CGFloat = 12
    }
    
    enum MostPopularDishes {
        static let spacing: CGFloat = 12
    }
    
    enum MainScreen {
        static let smollSpacing: CGFloat = 10
        static let spacing: CGFloat = 15
        static let topPadding:CGFloat = 24
        static let imageHeight: CGFloat = 237
    }
    
    enum Menu {
        static let imageHeight: CGFloat = 165
        static let spacing: CGFloat = 16
    }
    
    enum Feedback {
        static let dragIndicatorWidth: CGFloat = 64
        static let dragIndicatorHeight: CGFloat = 6
        
        static let topSpacing: CGFloat = 8
        static let headerBottomSpacing: CGFloat = 24
        static let horizontalPadding: CGFloat = 16
        static let bottomPadding: CGFloat = 24
        
        static let avatarSize: CGFloat = 76
        static let commentFieldHeight: CGFloat = 128
        static let commentCornerRadius: CGFloat = 12
        
        static let starSize: CGFloat = 30
        static let starsSpacing: CGFloat = 12
        static let smallStar: CGFloat = 16
        
        static let tabIndicatorHeight: CGFloat = 1.5
        static let tabSpacing: CGFloat = 10
        
        static let contentSpacing: CGFloat = 20
        static let sectionSpacing: CGFloat = 16
        static let profileSpacing: CGFloat = 12
        static let smallSpacing: CGFloat = 4
        
        static let placeholderHorizontalPadding: CGFloat = 16
        static let placeholderVerticalPadding: CGFloat = 14
        
        static let textEditorHorizontalPadding: CGFloat = 12
        static let textEditorVerticalPadding: CGFloat = 8
        
        static let bottomButtonPadding: CGFloat = 16
    }
    
    enum FailScreen {
        static let height: CGFloat = 250
        static let smallWidth: CGFloat = 150
        static let bigWidth: CGFloat = 300
    }
    
    enum DishInfoScreen {
        static let imageSize: CGFloat = 290
        static let smallSpacing: CGFloat = 5
        static let bigSpacing: CGFloat = 16
    }
        
    enum Profile {
        static let horizontalPadding: CGFloat = 16
        static let topPadding: CGFloat = 24
        static let bottomPadding: CGFloat = 24
        static let screenSpacing: CGFloat = 16
        
        static let headerLeadingPadding: CGFloat = 16
        static let cardHorizontalInset: CGFloat = 8
        
        static let bannerTopPadding: CGFloat = 12
        static let bannerHorizontalPadding: CGFloat = 24
        
        static let cardPadding: CGFloat = 16
        static let cardCornerRadius: CGFloat = 16
        static let cardContentSpacing: CGFloat = 16
        
        static let avatarTopPadding: CGFloat = 8
        static let avatarSize: CGFloat = 104
        static let avatarIconSize: CGFloat = 67
        static let photoSectionSpacing: CGFloat = 12
        
        static let identitySpacing: CGFloat = 4
    }
    
    enum Reservations {
        static let horizontalPadding: CGFloat = 16
        static let topPadding: CGFloat = 24
        static let bottomPadding: CGFloat = 24
        static let screenSpacing: CGFloat = 16
        static let headerLeadingPadding: CGFloat = 16
        
        static let cardSpacing: CGFloat = 16
        static let cardPadding: CGFloat = 14
        static let cardCornerRadius: CGFloat = 16
        static let cardBorderWidth: CGFloat = 1
        
        static let cardContentSpacing: CGFloat = 14
        static let infoSpacing: CGFloat = 12
        static let infoRowSpacing: CGFloat = 8
        static let buttonsSpacing: CGFloat = 8
        
        static let badgeHorizontalPadding: CGFloat = 10
        static let badgeVerticalPadding: CGFloat = 4
        
        static let deleteIconSize: CGFloat = 24
        static let infoIconSize: CGFloat = 16
        
        static let emptyStateSpacing: CGFloat = 16
        static let emptyStateTextSpacing: CGFloat = 4
        static let emptyStateTopSpacing: CGFloat = 110
        static let emptyStateContainerTopPadding: CGFloat = 40
        static let emptyImageSize: CGFloat = 64
        
        static let loaderHeight: CGFloat = 300
    }
}
