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
                
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: UI.DishCell.imageSize, height: UI.DishCell.imageSize)
                    .clipped()
                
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
    DishCell(dish: Dish(name: "Fresh Strawberry Mint Salad",
                        price: 13,
                        weight: "370",
                        imageUrl: ""))
}
