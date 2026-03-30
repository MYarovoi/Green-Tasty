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
                        .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                        .foregroundStyle(Color("Neutral600"))
                    
                    ServiceSegmentedControl(selectedTab: $viewModel.selectedTab)
                    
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
            if let feedback = viewModel.visitorFeedback {
                HStack(spacing: UI.profileSpacing) {
                    Image(feedback.waiterImageName)
                        .resizable()
                        .scaledToFill()
                        .frame(
                            width: UI.avatarSize,
                            height: UI.avatarSize
                        )
                        .clipShape(Circle())
                    
                    VStack(alignment: .leading, spacing: UI.smallSpacing) {
                        Text(feedback.waiterName)
                            .font(.custom("Poppins-Medium", size: LayoutConstants.bigFontSize))
                            .foregroundStyle(Color("NeutralNeutral 900"))
                        
                        Text("Waiter")
                            .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                            .foregroundStyle(Color("Neutral600"))
                        
                        HStack(spacing: UI.smallSpacing) {
                            Text(feedback.serviceRating)
                                .font(.custom("Poppins-Regular", size: LayoutConstants.fontSize))
                                .foregroundStyle(Color("NeutralNeutral 900"))
                            
                            Image("StarFill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: UI.smallStar, height: UI.smallStar)
                        }
                    }
                }
            }
            
            HStack(alignment: .center) {
                RatingStarsView(rating: viewModel.serviceRating) { value in
                    viewModel.updateRating(value, for: .service)
                }
                
                Spacer()
                
                Text("\(viewModel.serviceRating)/5 stars")
                    .font(.custom("Poppins-Medium", size: LayoutConstants.fontSize))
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
                    .font(.custom("Poppins-Medium", size: LayoutConstants.fontSize))
                    .foregroundStyle(Color("NeutralNeutral 900"))
            }
            
            FeedbackCommentField(
                text: $viewModel.cuisineComment,
                placeholder: "Add your comments"
            )
        }
    }
}

private struct GiveFeedbackViewPreviewContainer: View {
    @State private var viewModel: FeedbackViewModel = {
        let viewModel = FeedbackViewModel(
            feedbackManager: MOCK_FeedbackManager(),
            coordinator: AppCoordinator(),
            reservationId: "672846d5c951184d705b65d7",
            secretCode: "preview_secret_code"
        )
        
        viewModel.visitorFeedback = VisitorFeedbackResponse(
            accessToken: "mock_access_token",
            reservationId: "672846d5c951184d705b65d7",
            serviceRating: "4.96",
            waiterImageName: "WaiterMock",
            waiterName: "Mario Jast"
        )
        viewModel.serviceRating = 4
        viewModel.cuisineRating = 4
        
        return viewModel
    }()
    
    var body: some View {
        GiveFeedbackView(viewModel: viewModel)
    }
}

#Preview {
    GiveFeedbackViewPreviewContainer()
}
