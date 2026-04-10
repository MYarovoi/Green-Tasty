//
//  LaunchScreen.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 08.04.2026.
//

import SwiftUI

struct LaunchScreen: View {
    var body: some View {
        VStack {
            Image("LaunchLogo")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("NeutralNeutral 100"))
    }
}

#Preview {
    LaunchScreen()
}
