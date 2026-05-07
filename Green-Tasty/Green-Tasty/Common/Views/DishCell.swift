//
//  DishCell.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import SwiftUI

enum DishState {
    case available
    case unavailable
    
    init(from status: String) {
        switch status.uppercased() {
        case "AVAILABLE":
            self = .available
        case "ON_STOP":
            self = .unavailable
        default:
            self = .unavailable
        }
    }
}

struct DishCell: View {
    private typealias UI = LayoutConstants

    let dish: Dish
    let dishCellType: MenuType
    
    init(dish: Dish, dishCellType: MenuType = .menu) {
        self.dish = dish
        self.dishCellType = dishCellType
    }

    var body: some View {
        screen
    }
}

private extension DishCell {
    private var image: some View {
        AsyncImage(url: URL(string: dish.imageUrl)) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(width: UI.DishCell.imageSize, height: UI.DishCell.imageSize)

            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: UI.DishCell.imageSize, height: UI.DishCell.imageSize)
                    .clipped()
                    .clipShape(Circle())

            case .failure:
                Image(systemName: "photo")
                    .frame(width: UI.DishCell.imageSize, height: UI.DishCell.imageSize)

            @unknown default:
                EmptyView()
            }
        }
    }

    private var dishName: some View {
        Text(dish.name)
            .font(.custom("Poppins-Medium", size: UI.fontSize))
            .lineLimit(3)
            .multilineTextAlignment(.leading)
            .frame(height: UI.DishCell.dishNameHeight, alignment: .topLeading)
    }

    private var dishParameters: some View {
        HStack {
            Text(String(format: "%.2f$", dish.price))
            Spacer()
            Text(dish.weight)
        }
        .font(.custom("Poppins-Light", size: UI.fontSize))
    }
    
    private var orderButton: some View {
        ConfirmationButton(title: "Pre-order", width: UI.DishCell.buttonWidth) {
            //TODO: - ADD API REQUEST
            print("Pre-order button tapped")
        }
        .opacity(dish.dishState == .available ? 1 : 0)
        .disabled(dish.dishState != .available)
    }

    private var screen: some View {
        VStack(alignment: .center) {
            image
            VStack(alignment: .leading) {
                dishName
                dishParameters
            }
            
            if dishCellType == .preOrder {
                orderButton
            }
        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: UI.bigFontSize))
        .frame(width: UI.DishCell.cellWidth)
        .overlay {
            if dish.dishState == .unavailable {
                RoundedRectangle(cornerRadius: UI.bigFontSize)
                    .fill(Color(.blur).opacity(0.5))
                    .overlay(alignment: .topTrailing) {
                        Text("On Stop")
                            .font(.custom("Poppins-Light", size: UI.captionFontSize))
                            .padding(6)
                            .background(Color("Red100"))
                            .clipShape(Capsule())
                            .padding()
                    }
            }
        }
    }
}

#Preview {
    DishCell(dish: Dish(
        id: "dish-loc5-3",
        dishId: "dish-loc5-3",
        locationId: "loc-5",
        name: "Adjarian Khachapuri",
        price: 14.5,
        weight: "420g",
        imageUrl: "https://tm2-restaurant-user-photos-dev3.s3.amazonaws.com/images/dishes/dish-loc5-3.jpg",
        category: "MAIN_COURSES",
        popularityScore: 98,
        dietaryPreference: "VEGETARIAN",
        status: "AVAILABLE"
))
}
