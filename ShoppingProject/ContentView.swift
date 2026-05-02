//
//  ContentView.swift
//  ShoppingProject
//
//  Created by Furkan BAYIR on 2.05.26.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = ShoppingListViewModel()

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {

                List {
                    ForEach(viewModel.items) { item in
                        HStack {
                            Image(systemName: "cart.fill")
                                .foregroundColor(.blue)

                            Text(item.name)
                                .font(.body)

                            Spacer()
                        }
                        .padding(.vertical, 6)
                    }
                    .onDelete(perform: viewModel.deleteItem)
                }
                .listStyle(.insetGrouped)

                HStack {
                    TextField("Enter item...", text: $viewModel.newItemName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())

                    Button {
                        viewModel.addItem()
                    } label: {
                        Image(systemName: "plus")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(10)
                            .background(Color.blue)
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
            .navigationTitle("Shopping List")
        }
    }
}

#Preview {
    ContentView()
}
