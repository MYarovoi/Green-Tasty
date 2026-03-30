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
    
    var requestParameter: String {
        switch self {
        case .topRatedFirst:
            return "TOP_RATED"
        case .lowRatedFirst:
            return "LOW_RATED"
        case .newestFirst:
            return "NEWEST"
        case .oldestFirst:
            return "OLDEST"
        }
    }
}

struct CustomerReviewScreen: View {
    private typealias UI = LayoutConstants
    
    @Binding var sortCriteria: SortByComments
    @Binding var selectedTab: CommentSelection
    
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
    CustomerReviewScreen(sortCriteria: .constant(.topRatedFirst), selectedTab: .constant(.cuisine), viewModel: LocationScreenViewModel(restaurantId: "loc-1", coordinator: AppCoordinator(), restaurantManager: LIVE_RestaurantManager()))
}
