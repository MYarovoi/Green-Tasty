//
//  CustomerReviewScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 25.03.2026.
//

import SwiftUI

enum SortByComments: String, CaseIterable {
    case topRatedFirst = "Top Rated First"
    case lowRatedFirst = "Low Rated First"
    case newestFirst = "Newest First"
    case oldestFirst = "Oldest First"
}

struct CustomerReviewScreen: View {
    private typealias UI = LayoutConstants
    
    @State private var sortCriteria: SortByComments = .topRatedFirst
    @State private var isExpanded: Bool = false
    @State private var selectedTab: Tab = .service
    
    let viewModel: LocationScreenViewModel
    
    var body: some View {
        screen
    }
}

private extension CustomerReviewScreen {
    private var title: some View {
        Text("Customer Reviews")
            .font(.custom("Poppins-Medium", size: UI.mainScreenTitle))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding(.vertical)
    }
    
    private var comments: some View {
        ForEach(viewModel.feedbacks) { review in
            ReviewCell(review: review)
        }
    }
    
    private var screen: some View {
        VStack(alignment: .leading) {
            title
            ServiceSegmentedControl(selectedTab: $selectedTab)
                .padding(.bottom)
            SortMenuView(selectedOption: $sortCriteria)
                .padding(.bottom)
            comments
        }
        .background(Color("NeutralNeutral 100"))
    }
}

#Preview {
    CustomerReviewScreen(viewModel: LocationScreenViewModel(restaurantId: "loc-1", coordinator: AppCoordinator()))
}
