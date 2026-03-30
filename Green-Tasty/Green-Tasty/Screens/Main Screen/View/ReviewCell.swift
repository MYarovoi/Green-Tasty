//
//  ReviewCell.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 25.03.2026.
//

import SwiftUI

struct ReviewCell: View {
    private typealias UI = LayoutConstants
    
    let review: Feedback
    private var formatedDate: String {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")
        
        guard let date = inputFormatter.date(from: review.date) else { 
            return review.date 
        }
        
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "MMM d, yyyy"
        outputFormatter.locale = Locale(identifier: "en_US")
        
        return outputFormatter.string(from: date)
    }
    
    private var formattedRating: Int {
        Int(review.rate)
    }
    
    var body: some View {
        screen
    }
}

private extension ReviewCell {
    private var image: some View {
        AsyncImage(url: URL(string: review.userAvatarUrl)) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(width: UI.ReviewCell.imageSize, height: UI.ReviewCell.imageSize)
                
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: UI.ReviewCell.imageSize, height: UI.ReviewCell.imageSize)
                    .clipped()
                
            case .failure:
                Image(systemName: "photo")
                    .frame(width: UI.ReviewCell.imageSize, height: UI.ReviewCell.imageSize)
                
            @unknown default:
                EmptyView()
            }
        }
        .clipShape(Circle())
    }
    
    private var userInfo: some View {
        VStack(alignment: .leading, spacing: UI.ReviewCell.spacing) {
            Text(review.userName)
                .font(.custom("Poppins-Medium", size: UI.fontSize))
                .foregroundStyle(Color("NeutralNeutral 900"))
            
            Text(formatedDate)
                .font(.custom("Poppins-Light", size: UI.captionFontSize))
                .foregroundStyle(Color("NeutralNeutral 400"))
        }
        .padding(.horizontal, UI.elementSpacing)
    }
    
    private var rate: some View {
        ForEach(1...formattedRating, id: \.self) { _ in
            Image(systemName: "star.fill")
                .font(Font.system(size: UI.bigFontSize))
                .foregroundColor(Color("Orange400"))
        }
    }
    
    private var comment: some View {
        Text(review.comment)
            .font(.custom("Poppins-Light", size: UI.fontSize))
            .foregroundStyle(Color("NeutralNeutral 900"))
    }
    
    private var topSection: some View {
        HStack {
            image
            userInfo
            Spacer()
            rate
        }
    }
    
    private var screen: some View {
        VStack(alignment: .leading) {
            topSection
            comment
        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))
    }
}

#Preview {
    ReviewCell(review: Feedback(id: "1",
                                rate: 5,
                                comment: "Amazing service and very tasty food!",
                                userName: "John Doe",
                                userAvatarUrl: "https://images.unsplash.com/photo-1500648767791-00dcc994a43e",
                                date: "2026-03-18T11:20:00Z",
                                type: "",
                                locationId: "loc-1")
    )
}
