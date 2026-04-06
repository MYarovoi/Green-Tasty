//
//  LocationCell.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 24.03.2026.
//

import SwiftUI

struct LocationCell: View {
    private typealias UI = LayoutConstants
    
    let location: Location
    private var averageOccupancyConverted: String {
        let value = location.averageOccupancy
        return "\(Int(value * 100))%"
    }
    
    var body: some View {
        screen
    }
}

private extension LocationCell {
    private var image: some View {
        AsyncImage(url: URL(string: location.imageUrl)) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(height: UI.LocationCell.imageSize)
                
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
                    .frame(height: UI.LocationCell.imageSize)
                    .clipped()
                
            case .failure:
                Image(systemName: "photo")
                    .frame(height: UI.LocationCell.imageSize)
                
            @unknown default:
                EmptyView()
            }
        }
        
    }
    
    private var locationView: some View {
        HStack {
            Image("Location")
                .renderingMode(.template)
                .foregroundStyle(Color("Green200"))
            
            Text(location.address)
                .font(.custom("Poppins-Medium", size: UI.fontSize))
            
            Spacer()
        }
        .padding(.horizontal)
    }
    
    private var locationParameters: some View {
        VStack(spacing: UI.LocationCell.sectionSpacing) {
            HStack {
                Text("Total capacity: \(location.totalCapacity) tables")
                
                Spacer()
            }
            
            HStack {
                Text("Average occupancy: \(averageOccupancyConverted)")
                
                Spacer()
            }
        }
        .font(.custom("Poppins-Medium", size: UI.fontSize))
        .padding(.horizontal)
        .padding(.bottom)
    }
    
    private var screen: some View {
        VStack(spacing: UI.LocationCell.cellSpacing) {
            image
            locationView
            locationParameters
        }
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: UI.bigFontSize))
        .frame(height: UI.LocationCell.cellHeight)
    }
}

#Preview {
    LocationCell(location: Location(id: "",
                                    name: "Starbucks",
                                    address: "1 Deribasivska St, Odesa",
                                    description: "",
                                    photos: [""],
                                    totalCapacity: 30,
                                    averageOccupancy: 0.65,
                                    imageUrl: "",
                                    rating: 4.5,
                                    timeFrom: "10:00",
                                    timeTo: "18:00"))
}
