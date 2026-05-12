//
//  ContentView.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 11.05.2026.
//

import SwiftUI

struct ContentView: View {
  @State private var viewModel = ViewModel()

  var body: some View {
      Button {
        viewModel.execute()
      } label: {
        Text("Execute")
      }.padding()

      Spacer()
    }
  }

#Preview {
    ContentView()
}
