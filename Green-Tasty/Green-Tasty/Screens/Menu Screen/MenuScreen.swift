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

struct MenuScreen: View {
    private typealias UI = LayoutConstants

    @State var viewModel: MenuViewModel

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

    private var screen: some View {
        ScrollView {
            header
            MostPopularDishes(sortCriteria: $viewModel.sortCriteria, selectedCourse: $viewModel.selectedCourse, isLoadingDishes: $viewModel.isLoadingDishes, dishes: viewModel.sortedDishes, headerType: .menuPage, redirectToDishAction: { dish in
                guard let dishId = dish.id,
                      let locId = dish.locationId else { return }
                
                print("dID: \(dishId), lID: \(locId)")
                
                viewModel.presentDishInfoScreen(locationId: locId, dishId: dishId)
            })
                .padding(.bottom)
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
    MenuScreen(viewModel: vm)
}
