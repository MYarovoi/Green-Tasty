//
//  LoadMoreButton.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 11.03.2026.
//

import SwiftUI

struct LoadMoreButton: View {
    private typealias UI = LayoutConstants
    
    let viewModel: CheckTablesViewModel
    
    var body: some View {
        Button {
            viewModel.isExpandedMoreButton.toggle()
        } label: {
            HStack {
                Image(systemName: viewModel.isExpandedMoreButton ? "minus" : "plus")
                    .font(.system(size: UI.TimeSlotCell.imageSize))
                    .foregroundColor(Color("Green200"))
                
                Text(viewModel.isExpandedMoreButton ? "Hide" : "Show all")
                    .font(.custom("Poppins-Regular", size: UI.fontSize))
                    .fontWeight(.medium)
                    .foregroundStyle(Color("NeutralNeutral 900"))
            }
            .padding(.horizontal)
            .frame(height: UI.buttonHeight)
            .frame(maxWidth: .infinity)
            .overlay {
                RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                    .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
            }
        }
    }
}

#Preview {
    LoadMoreButton(viewModel: CheckTablesViewModel(restaurantManager: MOCK_RestaurantManager(), coordinator: AppCoordinator()))
}
