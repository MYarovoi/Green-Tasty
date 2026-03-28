//
//  SelectionSection.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 27.03.2026.
//

import SwiftUI

struct SelectionSection: View {
    private typealias UI = LayoutConstants
    
    @Binding var sortCriteria: SortByDish?
    @Binding var selectedCourse: Courses?
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                ForEach (Courses.allCases, id: \.self) { course in
                    Button {
                        selectedCourse = course
                    } label: {
                        Text(course.rawValue)
                            .font(.custom("Poppins-Medium", size: UI.fontSize))
                            .padding(12)
                            .background(
                                RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                                    .fill(selectedCourse == course ? Color("Green200") : Color.white)
                            )
                            .overlay {
                                RoundedRectangle(cornerRadius: UI.buttonCornerRadius)
                                    .stroke(Color("Green200"), lineWidth: UI.buttonBorderLineWidth)
                            }
                            .foregroundStyle(selectedCourse == course ? .white : Color("Green200"))
                        
                    }
                }
            }
            
            if let sortBinding = Binding($sortCriteria) {
                SortMenuView(selectedOption: sortBinding)
                    .padding(.top)
            }
        }
        .padding()
    }
}

#Preview {
    SelectionSection(sortCriteria: .constant(.dietary as SortByDish?),
                     selectedCourse: .constant(.appetizers as Courses?))
}
