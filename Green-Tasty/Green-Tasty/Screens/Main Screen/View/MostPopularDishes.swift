//
//  MostPopularDishes.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import SwiftUI

struct MostPopularDishes: View {
    private typealias UI = LayoutConstants
    
    let viewModel: MainScreenViewModel
    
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
    
    private var dishes: some View {
        LazyVGrid(columns: columns, spacing: UI.MostPopularDishes.spacing) {
            ForEach(viewModel.dishes, id: \.self) { dish in
                DishCell(dish: dish)
            }
        }
    }
    
    private var screen: some View {
        VStack(alignment: .leading) {
            title
            dishes
        }
        .background(Color("NeutralNeutral 100"))
    }
}

#Preview {
    MostPopularDishes(viewModel: MainScreenViewModel(coordinator: AppCoordinator()))
}
