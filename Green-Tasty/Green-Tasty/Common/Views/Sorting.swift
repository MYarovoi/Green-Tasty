//
//  SortMenuView.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 27.03.2026.
//

import SwiftUI

struct SortMenuView<Option: Hashable & CaseIterable & RawRepresentable>: View where Option.RawValue == String {
    private typealias UI = LayoutConstants
    
    @Binding var selectedOption: Option

    var body: some View {
        HStack {
            Text("Sort by:")
                .font(.custom("Poppins-Medium", size: UI.fontSize))
                .foregroundStyle(Color("NeutralNeutral 900"))

            SwiftUI.Menu {
                ForEach(Array(Option.allCases), id: \.self) { option in
                    Button {
                        selectedOption = option
                    } label: {
                        if selectedOption == option {
                            Label(option.rawValue, systemImage: "checkmark")
                        } else {
                            Text(option.rawValue)
                        }
                    }
                }
            } label: {
                HStack {
                    Text(selectedOption.rawValue)
                        .font(.custom("Poppins-SemiBold", size: UI.fontSize))
                        .foregroundStyle(Color("Green200"))

                    Spacer()

                    Image(systemName: "chevron.down")
                        .foregroundStyle(Color("Green200"))
                }
                .padding(UI.CustomerReview.filterPadding)
                .overlay {
                    RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                        .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
                }
            }
        }
    }
}

#Preview {
    SortMenuView<SortByComments>(selectedOption: .constant(.newestFirst))
}
