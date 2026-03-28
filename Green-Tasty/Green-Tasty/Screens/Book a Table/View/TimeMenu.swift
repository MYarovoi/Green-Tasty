//
//  TimeMenu.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 17.03.2026.
//

import SwiftUI

struct TimeMenu: View {
    private typealias UI = LayoutConstants
    
    let availableTime: [String]
    let action: (String) -> Void
    
    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(availableTime, id: \.self) { time in
                    TimeMenuCell(slotTime: time, action: action)
                }
            }
            .padding()
        }
        .clipShape(RoundedRectangle(cornerRadius: UI.buttonCornerRadius))
        .overlay {
            RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
        }
    }
}

#Preview {
    TimeMenu(availableTime: ["12:00", "13:00", "14:00", "19:00"],
             action: { _ in })
}
