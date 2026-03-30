//
//  ServiceSegmentedControl.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 25.03.2026.
//

import SwiftUI

enum CommentSelection: String, CaseIterable, Codable {
    case service = "SERVICE"
    case cuisine = "CUISINE"
    
    var title: String {
        switch self {
        case .service:
            return "Service"
        case .cuisine:
            return "Cuisine experience"
        }
    }
    
    var requestParameter: String {
        return self.rawValue
    }
}

struct ServiceSegmentedControl: View {
    private typealias UI = LayoutConstants
    
    @Binding var selectedTab: CommentSelection
    
    var body: some View {
        HStack(spacing: UI.ServiceSegmentedControl.spacing) {
            ForEach(CommentSelection.allCases, id: \.self) { tab in
                Button {
                    selectedTab = tab
                } label: {
                    Text(tab.title)
                        .font(.custom("Poppins-Medium", size: UI.bigFontSize))
                        .foregroundStyle(selectedTab == tab ? Color("Green200") : Color("NeutralNeutral 900"))
                        .overlay(alignment: .bottom) {
                            Rectangle()
                                .fill(selectedTab == tab ? Color("Green200") : Color.clear)
                                .frame(height: UI.ServiceSegmentedControl.lineFrame)
                                .offset(y: UI.ServiceSegmentedControl.offset)
                        }
                }
                .buttonStyle(.plain)
            }
            
            Spacer()
        }
        .background(alignment: .bottom) {
            Rectangle()
                .fill(Color.gray)
                .frame(height: UI.ServiceSegmentedControl.lineFrame)
                .offset(y: UI.ServiceSegmentedControl.offset)
        }
    }
}

#Preview {
    ServiceSegmentedControl(selectedTab: .constant(.cuisine))
}
