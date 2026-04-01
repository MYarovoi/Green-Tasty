//
//  MenuScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 25.03.2026.
//

import SwiftUI

enum Courses: String, CaseIterable {
    case appetizers = "Appetizers"
    case mains = "Main Cources"
    case desserts = "Desserts"
}

enum SortByDish: String, CaseIterable {
    case dietary = "Dietary Preferences"
    case price = "Price"
    case popularity = "Popularity"
    
}

struct MenuScreen: View {
    private typealias UI = LayoutConstants
    
    @State var viewModel: MenuViewModel
    
    var body: some View {
        screen
    }
}

private extension MenuScreen {
    @ViewBuilder
    private var header: some View {
        ZStack {
            Image("bookingScreenBackground")
                .resizable()
                .scaledToFill()
                .frame(height: UI.Menu.imageHeight)
                .frame(maxWidth: .infinity)
                .overlay(Color("BookingBackground").opacity(0.7))
                .clipped()
                .ignoresSafeArea(edges: .top)
            
            VStack(spacing: UI.Menu.spacing) {
                Button {
                    viewModel.coordinator.pop()
                } label: {
                    Image("Leading")
                    Spacer()
                }
                HStack {
                    Text("Menu")
                        .font(.custom("Poppins-Medium", size: UI.titleFontSize))
                        .foregroundStyle(Color("Green200"))
                    Spacer()
                }
            }
            .padding()
            .safeAreaPadding(.top)
        }
    }
    
    private var screen: some View {
        ScrollView {
            header
            MostPopularDishes(sortCriteria: $viewModel.sortCriteria, selectedCourse: $viewModel.selectedCourse, isLoadingDishes: $viewModel.isLoadingDishes, dishes: viewModel.dishes, headerType: .menuPage)
            
        }
        .scrollIndicators(.hidden)
        .ignoresSafeArea(edges: .top)
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    let vm = MenuViewModel(coordinator: AppCoordinator())
    MenuScreen(viewModel: vm)
}
