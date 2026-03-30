//
//  ServiceSegmentedControl.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 25.03.2026.
//

import SwiftUI

//TODO: - Align with API //IDK//
enum Tab: String, CaseIterable {
    case service = "Service"
    case cuisine = "Cuisine experience"
}

struct ServiceSegmentedControl: View {
    private typealias UI = LayoutConstants
    
    @Binding var selectedTab: Tab
    
    var body: some View {
        HStack(spacing: UI.ServiceSegmentedControl.spacing) {
            ForEach(Tab.allCases, id: \.self) { tab in
                Button {
                    selectedTab = tab
                } label: {
                    Text(tab.rawValue)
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

private struct ServiceSegmentedControlPreviewContainer: View {
    @State private var selectedTab: Tab = .service
    
    var body: some View {
        ServiceSegmentedControl(selectedTab: $selectedTab)
    }
}

#Preview {
    ServiceSegmentedControlPreviewContainer()
}
