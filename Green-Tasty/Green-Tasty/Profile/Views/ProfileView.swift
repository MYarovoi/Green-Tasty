//
//  ProfileView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 19.03.2026.
//

import SwiftUI

struct ProfileView: View {
    @Environment(SessionManager.self) private var sessionManager

    var body: some View {
        VStack {
            Spacer()

            CancelButton(title: "Sign Out") {
                sessionManager.endSession()
            }
            .padding(.horizontal, 24)

            Spacer()
        }
    }
}

#Preview {
    ProfileView()
        .environment(SessionManager(tokenStorage: TokenStorage()))
}
