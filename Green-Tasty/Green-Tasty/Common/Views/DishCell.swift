//
//  DishCell.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import SwiftUI

struct DishCell: View {
    private typealias UI = LayoutConstants

    let dish: Dish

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

            case let .success(image):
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
            Text(dish.weight ?? "")
        }
        .font(.custom("Poppins-Light", size: UI.fontSize))
    }

    private var screen: some View {
        VStack(alignment: .leading) {
            image
            dishName
            dishParameters
        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: UI.bigFontSize))
        .frame(width: UI.DishCell.cellWidth)
    }
}

#Preview {
    DishCell(dish: Dish(
        locationId: "loc_1",
        id: "dish_1",
        name: "Margherita Pizza",
        description: "Classic pizza with tomato sauce, mozzarella, and fresh basil.",
        price: 8.99,
        category: "Pizza",
        dietaryPreference: "Vegetarian",
        weight: "450g",
        imageUrl: "https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400"
    ))
}
