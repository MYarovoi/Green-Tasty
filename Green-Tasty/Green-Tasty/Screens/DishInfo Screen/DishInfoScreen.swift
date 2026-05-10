//
//  DishInfoScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 03.04.2026.
//

import SwiftUI

struct DishInfoScreen: View {
    private typealias UI = LayoutConstants
    
    @State var viewMode: DishInfoScreenViewModel
    
    let locationId: String
    let dishId: String
    
    var body: some View {
        screen
    }
}

private extension DishInfoScreen {
    private var header: some View {
        HStack {
            Spacer()

            CloseButton {
                viewMode.coordinator.dismissSheet()
            }
        }
        .padding(.bottom)
    }

    private var image: some View {
        HStack {
            Spacer()
            AsyncImage(url: URL(string: viewMode.dish?.imageUrl ?? "")) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(width: UI.DishInfoScreen.imageSize, height: UI.DishInfoScreen.imageSize)

                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: UI.DishInfoScreen.imageSize, height: UI.DishInfoScreen.imageSize)
                        .clipped()

                case .failure:
                    Image(systemName: "photo")
                        .frame(width: UI.DishInfoScreen.imageSize, height: UI.DishInfoScreen.imageSize)

                @unknown default:
                    EmptyView()
                }
            }
            .clipShape(Circle())
            Spacer()
        }
        .padding(.bottom)
    }

    private var infoSection: some View {
        VStack(alignment: .leading, spacing: UI.DishInfoScreen.bigSpacing) {
            Text(viewMode.dish?.name ?? "Unknown dish")
                .font(.custom("Poppins-Medium", size: UI.bigFontSize))
                .skeleton(isLoading: viewMode.isLoading)
            
            Text(viewMode.dish?.description ?? "No description")
                .font(.custom("Poppins-Light", size: UI.fontSize))
                .skeleton(isLoading: viewMode.isLoading)
            
            LabeledInfoText(label: "Calories: ", value: viewMode.dish?.caloriesKcal ?? "Unknown")
                .skeleton(isLoading: viewMode.isLoading)
            
            VStack(alignment: .leading, spacing: UI.DishInfoScreen.smallSpacing) {
                LabeledInfoText(label: "Protein: ", value: viewMode.dish?.proteins ?? "Unknown")
                    .skeleton(isLoading: viewMode.isLoading)
                
                LabeledInfoText(label: "Fats: ", value: viewMode.dish?.fats ?? "Unknown")
                    .skeleton(isLoading: viewMode.isLoading)
                
                LabeledInfoText(label: "Carbohydrates: ", value: viewMode.dish?.carbohydrates ?? "Unknown")
                    .skeleton(isLoading: viewMode.isLoading)
            }
            
            LabeledInfoText(label: "Vitamins and minerals: ", value: viewMode.dish?.vitaminsAndMinerals ?? "Unknown")
                .skeleton(isLoading: viewMode.isLoading)
        }
    }

    private var footer: some View {
        HStack {
            Text(String(format: "%.2f $", viewMode.dish?.price ?? 0.0))
                .skeleton(isLoading: viewMode.isLoading)
            
            Spacer()
            
            Text(viewMode.dish?.weight ?? "0.0")
                .skeleton(isLoading: viewMode.isLoading)
        }
        .font(.custom("Poppins-Medium", size: UI.bigFontSize))
        .padding(.vertical)
    }

    private var screen: some View {
        VStack(alignment: .leading) {
            header
            image
            infoSection
            footer
            Spacer()
        }
        .foregroundStyle(Color.neutralNeutral900)
        .padding()
        .background(Color.neutralNeutral100)
        .task {
            await viewMode.getDish(locationId: locationId, dishId: dishId)
        }
    }
}

#Preview {
    DishInfoScreen(viewMode: DishInfoScreenViewModel(restaurantManager: MockRestaurantManager(),
                                                     coordinator: AppCoordinator()),
                   locationId: "loc-1",
                   dishId: "dish-1")
}
