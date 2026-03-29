//
//  FeedbackTabBar.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 30.03.2026.
//

import SwiftUI

struct FeedbackTabBar: View {
    private typealias UI = LayoutConstants.Feedback
    
    @Binding var selectedTab: FeedbackTab
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(FeedbackTab.allCases, id: \.self) { tab in
                Button {
                    selectedTab = tab
                } label: {
                    VStack(spacing: UI.tabSpacing) {
                        Text(tab.title)
                            .font(.custom("Poppins-Medium", size: 16))
                            .foregroundStyle(
                                selectedTab == tab
                                ? Color("Green200")
                                : Color("NeutralNeutral 900")
                            )
                        
                        Rectangle()
                            .fill(selectedTab == tab ? Color("Green200") : Color("NeutralNeutral 200"))
                            .frame(height: UI.tabIndicatorHeight)
                    }
                }
                .buttonStyle(.plain)
                .frame(maxWidth: .infinity)
            }
        }
    }
}

private struct FeedbackTabBarPreviewContainer: View {
    @State private var selectedTab: FeedbackTab = .service
    
    var body: some View {
        FeedbackTabBar(selectedTab: $selectedTab)
            .padding()
    }
}

#Preview {
    FeedbackTabBarPreviewContainer()
}
