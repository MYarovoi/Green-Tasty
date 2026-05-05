//
//  LocationScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 25.03.2026.
//

import SwiftUI

struct LocationScreen: View {
    private typealias UI = LayoutConstants

    @State var viewModel: LocationScreenViewModel
    let restaurant: Location

    var body: some View {
        screen
    }
}

private extension LocationScreen {
    
    private var currentRestaurant: Location {
        viewModel.restaurant ?? restaurant
    }
    
    private var backButton: some View {
        HStack {
            Button {
                viewModel.coordinator.pop()
            } label: {
                Image("Leading")
                Spacer()
            }
        }
    }

    @ViewBuilder
    private var info: some View {
        HStack {
            Image("Location")
                .renderingMode(.template)
                .foregroundStyle(Color("Green200"))

            Text(currentRestaurant.address)

            Spacer()

            Text(String(format: "%.1f", currentRestaurant.displayRating))

            Image(systemName: "star.fill")
                .font(.system(size: 20))
                .foregroundStyle(Color("Orange400"))

        }
        .font(.custom("Poppins-Medium", size: UI.fontSize))
        .foregroundStyle(Color("NeutralNeutral 900"))

        Text(currentRestaurant.description)
            .font(.custom("Poppins-Light", size: UI.fontSize))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding(.vertical)
    }

    // TODO: - REFACTOR TO COMPONENT
    private var image: some View {
        AsyncImage(url: URL(string: currentRestaurant.imageUrl)) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(width: UI.DishCell.imageSize, height: UI.DishCell.imageSize)

            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
                    .frame(height: 251)
                    .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))

            case .failure:
                Image(systemName: "photo")
                    .frame(width: UI.DishCell.imageSize, height: UI.DishCell.imageSize)
                    .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))

            @unknown default:
                EmptyView()
            }
        }
    }

    private var screen: some View {
        ScrollView {
            VStack(alignment: .center, spacing: 0) {
                backButton
                MainHeader(title: "Green & Tasty")
                    .padding(.vertical)
                info
                image
                MostPopularDishes(isLoadingDishes: $viewModel.isLoadingDishes, dishes: viewModel.specialDishes, headerType: .location, redirectToDishAction: { dish in
                    guard let dishId = dish.id,
                          let locId = dish.locationId else { return }
                    
                    viewModel.presentDishInfoScreen(locationId: locId, dishId: dishId)
                })
                CustomerReviewScreen(sortCriteria: $viewModel.sortCriteria,
                                     selectedTab: $viewModel.selectedTab,
                                     viewModel: viewModel)
            }
        }
        .padding(.horizontal)
        .scrollIndicators(.hidden)
        .navigationBarBackButtonHidden(true)
        .background(
            Color("NeutralNeutral 100")
                .ignoresSafeArea()
        )
        .task {
                await viewModel.fetchData()
        }
    }
}

#Preview {
    LocationScreen(viewModel: LocationScreenViewModel(restaurantId: "loc-1",
                                                      coordinator: AppCoordinator(),
                                                      restaurantManager: LiveRestaurantManager()),
                   restaurant: Location(id: "loc-1",
                                        name: "Avi Place",
                                        address: "48 Rustaveli Avenue",
                                        description: "Located on bustling Rustaveli Avenue, this branch offers a perfect mix of city energy and a cozy atmosphere. Known for our fresh, locally sourced dishes, we focus on health and sustainability, featuring Georgian cuisine with a modern twist. The menu includes vegetarian and vegan options, along with exclusive seasonal specials. With its spacious outdoor terrace, this location is ideal for both casual lunches and intimate dinners.",
                                        photos: [""],
                                        totalCapacity: 30,
                                        averageOccupancy: 50,
                                        imageUrl: "https://images.unsplash.com/photo-1552566626-52f8b828add9?w=800",
                                        stars: 4,
                                        rating: 5,
                                        timeFrom: "10:00",
                                        timeTo: "18:00"))
}
