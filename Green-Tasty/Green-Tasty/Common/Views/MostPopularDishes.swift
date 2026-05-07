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
    let dishCellType: MenuType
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
        dishCellType: MenuType,
        redirectToDishAction: @escaping (Dish) -> Void
    ) {
        self._sortCriteria = sortCriteria
        self._selectedCourse = selectedCourse
        self.redirectToDishAction = redirectToDishAction
        self.dishes = dishes
        self.headerType = headerType
        self.dishCellType = dishCellType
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
                    DishCell(dish: dish, dishCellType: dishCellType)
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
            )
        ],
        headerType: .location,
        dishCellType: .preOrder,
        redirectToDishAction: { _ in }
    )
}
