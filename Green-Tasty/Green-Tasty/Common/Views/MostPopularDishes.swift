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
            .init(name: "Fresh 123 Mi4nt Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Straw43b5435erry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Stra5wb345erry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Strawbe567rry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh 123 M09int Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Stra9789wb5435erry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Str354awb345erry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
            .init(name: "Fresh Straw123be567rry Mint Salad", price: 17, weight: "430 g", imageUrl: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c")
        ],
        headerType: .location,
        redirectToDishAction: { _ in }
    )
}
