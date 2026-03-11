//
//  LoadMoreButton.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 11.03.2026.
//

import SwiftUI

struct LoadMoreButton: View {
    var body: some View {
        Button {
            //TODO: - ADD NAVIGATION
        } label: {
            HStack {
                Image(systemName: "plus")
                    .font(.system(size: 16))
                    .foregroundColor(Color("Green200"))
                
                Text("Show all")
                    .font(.custom("Poppins-Regular", size: 14))
                    .fontWeight(.medium)
                    .foregroundStyle(Color("NeutralNeutral 900"))
            }
            .padding(.horizontal)
            .frame(height: 48)
            .frame(maxWidth: .infinity)
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color("Green200"), lineWidth: 1)
            }
        }

        

    }
}

#Preview {
    LoadMoreButton()
}
