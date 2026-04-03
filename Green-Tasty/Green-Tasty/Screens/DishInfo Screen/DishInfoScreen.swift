//
//  DishInfoScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 03.04.2026.
//

import SwiftUI

struct DishInfoScreen: View {
    private typealias UI = LayoutConstants
    
    let coordinator: AppCoordinator
    let dishImage: String
    let dishName: String
    let dishDescription: String
    let calories: String
    let protein: String
    let fats: String
    let carbohydrates: String
    let vitamins: String
    let price: Int
    let weight: Int
    
    var body: some View {
        screen
    }
}

private extension DishInfoScreen {
    private var header: some View {
        HStack {
            Spacer()
            
            CloseButton {
                coordinator.dismissSheet()
            }
        }
        .padding(.bottom)
    }
    
    private var image: some View {
        HStack {
            Spacer()
            AsyncImage(url: URL(string: dishImage)) { phase in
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
            Spacer()
        }
        .padding(.bottom)
    }
    
    private var infoSection: some View {
        VStack(alignment: .leading, spacing: UI.DishInfoScreen.bigSpacing) {
            Text(dishName)
                .font(.custom("Poppins-Mediun", size: UI.bigFontSize))
            
            Text(dishDescription)
                .font(.custom("Poppins-Light", size: UI.fontSize))
            
            LabeledInfoText(label: "Calories: ", value: "\(calories)g")
            
            VStack(alignment: .leading, spacing: UI.DishInfoScreen.smallSpacing) {
                LabeledInfoText(label: "Protein: ", value: "\(protein)g")
                
                LabeledInfoText(label: "Fats: ", value: "\(fats)g")
                
                LabeledInfoText(label: "Carbohydrates: ", value: "\(carbohydrates)g")
            }
            
            LabeledInfoText(label: "Vitamins and minerals: ", value: "\(vitamins)g")
        }
    }
    
    private var footer: some View {
        HStack {
            Text("\(price) $")
            
            Spacer()
            
            Text("\(weight) g")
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
    }
}

#Preview {
    DishInfoScreen(coordinator: AppCoordinator(),
                   dishImage: "https://images.unsplash.com/photo-1565299624946-b28f40a0ae38",
                   dishName: "Fresh Strawberry Mint Salad",
                   dishDescription: "Strawberries, spinach, mint leaves, feta or goat cheese, walnuts, balsamic glaze, poppy seeds.",
                   calories: "503",
                   protein: "18 - 20",
                   fats: "33 - 35",
                   carbohydrates: "30 - 35",
                   vitamins: "Vitamin C, Vitamin A, calcium, and iron.",
                   price: 15,
                   weight: 430)
}
