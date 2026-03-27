//
//  MostPopularDishes.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import SwiftUI

struct MostPopularDishes: View {
    private typealias UI = LayoutConstants
    
    let dishes: [Dish]
    
    private let columns = [
        GridItem(.flexible(), spacing: 3),
        GridItem(.flexible(), spacing: 3)
    ]
    
    var body: some View {
        screen
    }
}

private extension MostPopularDishes {
    private var title: some View {
        Text("Most Popular Dishes")
            .font(.custom("Poppins-Medium", size: UI.mainScreenTitle))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding()
    }
    
    private var dishesView: some View {
        LazyVGrid(columns: columns, spacing: UI.MostPopularDishes.spacing) {
            ForEach(dishes, id: \.self) { dish in
                DishCell(dish: dish)
            }
        }
    }
    
    private var screen: some View {
        VStack(alignment: .leading) {
            title
            dishesView
        }
        .background(Color("NeutralNeutral 100"))
    }
}

#Preview {
    MostPopularDishes(dishes: [
        .init(name: "Fresh 123 Mi4nt Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Straw43b5435erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Stra5wb345erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Strawbe567rry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh 123 M09int Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Stra9789wb5435erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Str354awb345erry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
        .init(name: "Fresh Straw123be567rry Mint Salad", price: "17 $", weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c")
    ])
}
