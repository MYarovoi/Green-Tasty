//
//  LocationsView.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import SwiftUI

struct LocationsView: View {
    private typealias UI = LayoutConstants
    
    let viewModel: MainScreenViewModel
    
    @Binding var isLoadingLocations: Bool
    
    var body: some View {
        screen
    }
}

private extension LocationsView {
    private var title: some View {
        Text("Locations")
            .font(.custom("Poppins-Medium", size: UI.mainScreenTitle))
            .foregroundStyle(Color("NeutralNeutral 900"))
            .padding()
    }
    
    private var location: some View {
        Group {
            if viewModel.isLoadingLocations {
                loadingView
            } else if viewModel.locations.isEmpty {
                FailScreen(image: .location)
            } else {
                locationsList
            }
        }
    }
    
    private var loadingView: some View {
        ProgressView()
            .scaleEffect(1.5)
            .frame(maxWidth: .infinity, minHeight: UI.loaderSize)
    }
    
    private var locationsList: some View {
        ForEach(viewModel.locations) { location in
            Button {
                viewModel.presentRestaurantDetails(location)
            } label: {
                LocationCell(location: location)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal)
        .padding(.bottom, UI.LocationsView.bottomPadding)
    }
    
    private var screen: some View {
        VStack(alignment: .leading) {
            title
            location
        }
        .background(Color("NeutralNeutral 100"))
    }
}


#Preview {
    LocationsView(viewModel: MainScreenViewModel(coordinator: AppCoordinator(),
                                                 restaurantManager: MOCK_RestaurantManager()),
                  isLoadingLocations: .constant(true))
}
