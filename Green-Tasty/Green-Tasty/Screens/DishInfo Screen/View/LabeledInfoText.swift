//
//  LabeledInfoText.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 03.04.2026.
//

import SwiftUI

struct LabeledInfoText: View {
    let label: String
    let value: String
    
    var body: some View {
        Text("\(Text(label).font(.custom("Poppins-Medium", size: 14)))\(Text(value).font(.custom("Poppins-Light", size: 14)))")
    }
}

#Preview {
    LabeledInfoText(label: "Fats: ",
                    value: "120 - 130g")
}
