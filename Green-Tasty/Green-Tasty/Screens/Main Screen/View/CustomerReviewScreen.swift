//
//  CustomerReviewScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 25.03.2026.
//

import SwiftUI

enum SortBy: String, CaseIterable {
    case topRatedFirst = "Top Rated First"
    case lowRatedFirst = "Low Rated First"
    case newestFirst = "Newest First"
    case oldestFirst = "Oldest First"
}

struct CustomerReviewScreen: View {
    private typealias UI = LayoutConstants
    
    @State private var sortCriteria: SortBy = .topRatedFirst
    @State private var isExpanded: Bool = false
    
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
    
    private var filter: some View {
        HStack {
            Text("Sort by:")
                .font(.custom("Poppins-Medium", size: UI.fontSize))
                .foregroundStyle(Color("NeutralNeutral 900"))
            
            Menu {
                ForEach(SortBy.allCases, id: \.self) { option in
                    Button {
                        sortCriteria = option
                    } label: {
                        if sortCriteria == option {
                            Label(option.rawValue, systemImage: "checkmark")
                        } else {
                            Text(option.rawValue)
                        }
                    }
                }
            } label: {
                HStack {
                    Text(sortCriteria.rawValue)
                        .font(.custom("Poppins-SemiBold", size: UI.fontSize))
                        .foregroundStyle(Color("Green200"))
                    
                    Spacer()
                    
                    Image(systemName: "chevron.down")
                        .foregroundStyle(Color("Green200"))
                }
                .padding(UI.CustomerReview.filterPadding)
                .overlay {
                    RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                        .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
                }
            }
        }
        .padding(.bottom)
    }
    
    private var comments: some View {
        ForEach(viewModel.feedbacks) { review in
            ReviewCell(review: review)
        }
    }
    
    private var screen: some View {
        VStack(alignment: .leading) {
            title
            ServiceSegmentedControl()
                .padding(.bottom)
            filter
            comments
        }
        .background(Color("NeutralNeutral 100"))
    }
}

#Preview {
    CustomerReviewScreen(viewModel: LocationScreenViewModel(restaurantId: "loc-1", coordinator: AppCoordinator()))
}
