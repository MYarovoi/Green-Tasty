//
//  MenuScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 25.03.2026.
//

import SwiftUI

enum Courses: String, CaseIterable {
    case appetizers = "Appetizers"
    case mains = "Main Courses"
    case desserts = "Desserts"

    var sortingOption: String {
        switch self {
        case .appetizers: return "APPETIZERS"
        case .mains: return "MAIN_COURSES"
        case .desserts: return "DESSERTS"
        }
    }
}

enum SortByDish: String, CaseIterable {
    case dietary = "Dietary Preferences"
    case price = "Price"
    case popularity = "Popularity"

    var sortingOption: String {
        switch self {
        case .dietary: return "DIETARY"
        case .price: return "PRICE"
        case .popularity: return "POPULARITY"
        }
    }
}

enum MenuType {
    case menu
    case preOrder
}

struct MenuScreen: View {
    private typealias UI = LayoutConstants

    @State var viewModel: MenuViewModel
    
    var menuType: MenuType
    var reservation: ReservationItem?
    
    init(viewModel: MenuViewModel, menuType: MenuType = .menu, reservation: ReservationItem? = nil) {
        self.viewModel = viewModel
        self.menuType = menuType
        self.reservation = reservation
    }

    var body: some View {
        screen
    }
}

private extension MenuScreen {
    @ViewBuilder
    private var header: some View {
        VStack {
            VStack(spacing: UI.Menu.spacing) {
                Button {
                    viewModel.coordinator.pop()
                } label: {
                    Image("Leading")
                    Spacer()
                }
                .padding(.top)

                HStack {
                    Text("Menu")
                        .font(.custom("Poppins-Medium", size: UI.titleFontSize))
                        .foregroundStyle(Color("Green200"))
                    Spacer()
                }
            }
            .padding()
            .safeAreaPadding(.top)
        }
        .background {
            Image("bookingScreenBackground")
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .overlay(Color("BookingBackground").opacity(0.7))
                .clipped()
                .ignoresSafeArea(edges: .top)
        }
    }
    
    @ViewBuilder
    private var preOrderSection: some View {
        if menuType == .preOrder, let res = reservation {
            Text("You are making a pre-order for the reservation \(Text("\(res.locationAddress ?? ""), Table \(res.tableNumber), \(res.date), \(res.timeFrom) - \(res.timeTo)").font(.custom("Poppins-SemiBold", size: 14)))")
                .font(.custom("Poppins-Regular", size: 14))
                .foregroundStyle(.black)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color("Green 100"))
        }
    }

    private var screen: some View {
        ScrollView {
            header
            
            VStack(spacing: 0) {
                preOrderSection
                    .padding(.horizontal)
                    .padding(.top)
                
                MostPopularDishes(sortCriteria: $viewModel.sortCriteria, selectedCourse: $viewModel.selectedCourse, isLoadingDishes: $viewModel.isLoadingDishes, dishes: viewModel.sortedDishes, headerType: .menuPage, dishCellType: menuType, redirectToDishAction: { dish in
                    viewModel.presentDishInfoScreen(dish)})
                    .padding(.bottom)
            }
            .background(Color.neutralNeutral100)
        }
        .task {
            await viewModel.fetchDishes()
        }
        .onChange(of: viewModel.selectedCourse) {
            Task {
                await viewModel.fetchDishes()
            }
        }
        .background(Color.neutralNeutral100)
        .scrollIndicators(.hidden)
        .ignoresSafeArea(edges: .top)
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    let vm = MenuViewModel(coordinator: AppCoordinator(),
                           restaurantManager: MockRestaurantManager())
    MenuScreen(viewModel: vm, menuType: .preOrder, reservation: ReservationItem(reservationId: "1",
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
                                                                                cuisineFeedbackId: nil))
}
