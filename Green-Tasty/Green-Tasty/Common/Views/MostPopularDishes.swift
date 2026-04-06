//
//  MostPopularDishes.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import SwiftUI

enum HeaderType {
    case location
    case mainPage
    case menuPage
}

struct MostPopularDishes: View {
    private typealias UI = LayoutConstants
    
    @Binding var sortCriteria: SortByDish?
    @Binding var selectedCourse: Courses?
    @Binding var isLoadingDishes: Bool
    
    let dishes: [Dish]
    let headerType: HeaderType
    let redirectToDishAction: (_ dish: Dish) -> Void
    
    private let columns = [
        GridItem(.flexible(), spacing: 3),
        GridItem(.flexible(), spacing: 3)
    ]
    
    init(
        sortCriteria: Binding<SortByDish?> = .constant(nil),
        selectedCourse: Binding<Courses?> = .constant(nil),
        isLoadingDishes: Binding<Bool>,
        dishes: [Dish],
        headerType: HeaderType,
        redirectToDishAction: @escaping (Dish) -> Void
    ) {
        self._sortCriteria = sortCriteria
        self._selectedCourse = selectedCourse
        self.redirectToDishAction = redirectToDishAction
        self.dishes = dishes
        self.headerType = headerType
        self._isLoadingDishes = isLoadingDishes
    }
    
    var body: some View {
        screen
    }
}

private extension MostPopularDishes {
    @ViewBuilder
    private var title: some View {
        switch headerType {
        case .location:
            titleText("Specialty Dishes")
        case .mainPage:
            titleText("Most Popular Dishes")
        case .menuPage:
            SelectionSection(sortCriteria: $sortCriteria, selectedCourse: $selectedCourse)
        }
    }
    
    @ViewBuilder
    private var dishesView: some View {
        if isLoadingDishes {
            loadingView
        } else if dishes.isEmpty {
            FailScreen(image: .dish)
        } else {
            dishesGrid
        }
    }
    
    private var loadingView: some View {
        ProgressView()
            .scaleEffect(1.5)
            .frame(maxWidth: .infinity, minHeight: UI.loaderSize)
    }
    
    private var dishesGrid: some View {
        LazyVGrid(columns: columns, spacing: UI.MostPopularDishes.spacing) {
            ForEach(dishes, id: \.self) { dish in
                Button {
                    redirectToDishAction(dish)
                } label: {
                    DishCell(dish: dish)
                }
                .buttonStyle(.plain)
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
    
    private func titleText(_ text: String) -> some View {
        Text(text)
            .font(.custom("Poppins-Medium", size: UI.mainScreenTitle))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding()
    }
}

#Preview {
    MostPopularDishes(
        sortCriteria: .constant(.dietary),
        selectedCourse: .constant(.appetizers),
        isLoadingDishes: .constant(false),
        dishes: [
            Dish(
                locationId: "loc_1",
                id: "dish_1",
                name: "Margherita Pizza",
                description: "Classic pizza with tomato sauce, mozzarella, and fresh basil.",
                price: 8.99,
                category: "Pizza",
                dietaryPreference: "Vegetarian",
                weight: "450g",
                imageUrl: "https://example.com/pizza.jpg"
            ),
            Dish(
                locationId: "loc_2",
                id: "dish_2",
                name: "Chicken Caesar Salad",
                description: "Grilled chicken, romaine lettuce, parmesan, and Caesar dressing.",
                price: 7.49,
                category: "Salad",
                dietaryPreference: nil,
                weight: "300g",
                imageUrl: "https://example.com/caesar.jpg"
            ),
            Dish(
                locationId: "loc_3",
                id: "dish_3",
                name: "Beef Burger",
                description: "Juicy beef patty with cheddar, lettuce, tomato, and sauce.",
                price: 9.99,
                category: "Burger",
                dietaryPreference: nil,
                weight: "500g",
                imageUrl: "https://example.com/burger.jpg"
            ),
            Dish(
                locationId: "loc_4",
                id: "dish_4",
                name: "Sushi Set",
                description: "Assorted sushi rolls with salmon, tuna, and avocado.",
                price: 12.99,
                category: "Japanese",
                dietaryPreference: "Gluten-Free",
                weight: "350g",
                imageUrl: "https://example.com/sushi.jpg"
            ),
            Dish(
                locationId: "loc_5",
                id: "dish_5",
                name: "Pasta Carbonara",
                description: "Creamy pasta with pancetta, parmesan, and egg sauce.",
                price: 10.49,
                category: "Pasta",
                dietaryPreference: nil,
                weight: "400g",
                imageUrl: "https://example.com/carbonara.jpg"
            )
        ],
        headerType: .location,
        redirectToDishAction: { _ in }
    )
}
