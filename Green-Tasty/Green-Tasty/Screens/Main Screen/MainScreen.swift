//
//  MainScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import SwiftUI

struct MainScreen: View {
    private typealias UI = LayoutConstants

    @State var viewModel: MainScreenViewModel

    var body: some View {
        screen
    }
}

private extension MainScreen {
    @ViewBuilder
    private var info: some View {
        VStack(spacing: 0) {
            VStack(spacing: UI.MainScreen.smollSpacing) {
                VStack(alignment: .leading, spacing: UI.MainScreen.spacing) {
                    Text("A network of restaurants in Tbilisi, Georgia, offering fresh, locally sourced dishes with a focus on health and sustainability.")

                    Text("Our diverse menu includes vegetarian and vegan options, crafted to highlight the rich flavors of Georgian cuisine with a modern twist.")
                }
                .padding(.horizontal)
                .font(.custom("Poppins-Light", size: UI.fontSize))
                .foregroundStyle(Color.white)

                ConfirmationButton(title: "View Menu") {
                    viewModel.presentMenu()
                }
                .padding(.top)
            }
            .padding(.top, UI.MainScreen.topPadding)
            .background(Color("NeutralNeutral 900"))
            .zIndex(1)

            Image("bookingScreenBackground")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: UI.MainScreen.imageHeight)
                .frame(maxWidth: .infinity)
                .clipped()
        }
    }

    private var screen: some View {
        ScrollView {
            VStack(spacing: 0) {
                MainHeader(title: "Green & Tasty")
                    .padding(.horizontal)
                info
                MostPopularDishes(isLoadingDishes: $viewModel.isLoadingDishes, dishes: viewModel.dishes, headerType: .mainPage, redirectToDishAction: { dish in
                    guard let dishId = dish.id,
                          let locId = dish.locationId else { return }
                    
                    self.viewModel.presentDishInfoScreen(locationId: locId, dishId: dishId)
                })
                LocationsView(viewModel: viewModel, isLoadingLocations: $viewModel.isLoadingLocations)
            }
        }
        .scrollIndicators(.hidden)
        .background(Color("NeutralNeutral 900"))
        .navigationBarBackButtonHidden(true)
        .task {
                await viewModel.fetchData()
        }
    }
}

#Preview {
    MainScreen(viewModel: MainScreenViewModel(coordinator: AppCoordinator(),
                                              restaurantManager: MockRestaurantManager()))
}
