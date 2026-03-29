//
//  GiveFeedbackView.swift
//  Green-Tasty
//
//  Created by Софія Шаламай on 30.03.2026.
//

import SwiftUI

struct GiveFeedbackView: View {
    private typealias UI = LayoutConstants.Feedback
    
    @State var viewModel: FeedbackViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            Capsule()
                .fill(Color("NeutralNeutral 200"))
                .frame(width: UI.dragIndicatorWidth, height: UI.dragIndicatorHeight)
                .padding(.top, UI.topSpacing)
                .padding(.bottom, UI.horizontalPadding)
            
            Header(title: "Give Feedback") {
                viewModel.coordinator.dismissSheet()
            }
            .padding(.horizontal, UI.horizontalPadding)
            .padding(.bottom, UI.headerBottomSpacing)
            
            ScrollView {
                VStack(alignment: .leading, spacing: UI.contentSpacing) {
                    Text("Please rate your experience below")
                        .font(.custom("Poppins-Regular", size: 14))
                        .foregroundStyle(Color("Neutral600"))
                    
                    FeedbackTabBar(selectedTab: $viewModel.selectedTab)
                    
                    tabContent
                }
                .padding(.horizontal, UI.horizontalPadding)
                .padding(.bottom, UI.bottomPadding)
            }
            .scrollIndicators(.hidden)
            
            ConfirmationButton(title: "Submit Feedback") {
                Task {
                    await viewModel.submitFeedback()
                }
            }
            .padding(UI.bottomButtonPadding)
        }
        .background(Color("NeutralNeutral 100"))
        .task {
            await viewModel.onAppear()
        }
    }
    
    @ViewBuilder
    private var tabContent: some View {
        switch viewModel.selectedTab {
        case .service:
            serviceContent
        case .cuisine:
            cuisineContent
        }
    }
    
    private var serviceContent: some View {
        VStack(alignment: .leading, spacing: UI.sectionSpacing) {
            HStack(spacing: UI.profileSpacing) {
                Image(viewModel.visitorFeedback?.waiterImageName ?? "WaiterMock")
                    .resizable()
                    .scaledToFill()
                    .frame(
                        width: UI.avatarSize,
                        height: UI.avatarSize
                    )
                    .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: UI.smallSpacing) {
                    Text(viewModel.visitorFeedback?.waiterName ?? "Mario Jast")
                        .font(.custom("Poppins-Medium", size: 16))
                        .foregroundStyle(Color("NeutralNeutral 900"))
                    
                    Text("Waiter")
                        .font(.custom("Poppins-Regular", size: 14))
                        .foregroundStyle(Color("Neutral600"))
                    
                    HStack(spacing: UI.smallSpacing) {
                        Text(viewModel.visitorFeedback?.serviceRating ?? "4.96")
                            .font(.custom("Poppins-Regular", size: 14))
                            .foregroundStyle(Color("NeutralNeutral 900"))
                        
                        Image("StarFill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: UI.smallStar, height: UI.smallStar)
                    }
                }
            }
            
            HStack(alignment: .center) {
                RatingStarsView(rating: viewModel.serviceRating) { value in
                    viewModel.updateRating(value, for: .service)
                }
                
                Spacer()
                
                Text("\(viewModel.serviceRating)/5 stars")
                    .font(.custom("Poppins-Medium", size: 14))
                    .foregroundStyle(Color("NeutralNeutral 900"))
            }
            
            FeedbackCommentField(
                text: $viewModel.serviceComment,
                placeholder: "Add your comments"
            )
        }
    }
    
    private var cuisineContent: some View {
        VStack(alignment: .leading, spacing: UI.sectionSpacing) {
            HStack(alignment: .center) {
                RatingStarsView(rating: viewModel.cuisineRating) { value in
                    viewModel.updateRating(value, for: .cuisine)
                }
                
                Spacer()
                
                Text("\(viewModel.cuisineRating)/5 stars")
                    .font(.custom("Poppins-Medium", size: 14))
                    .foregroundStyle(Color("NeutralNeutral 900"))
            }
            
            FeedbackCommentField(
                text: $viewModel.cuisineComment,
                placeholder: "Add your comments"
            )
        }
    }
}

#Preview {
    GiveFeedbackView(viewModel: .preview)
}
