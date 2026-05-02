//
//  ShoppingListViewModel.swift
//  ShoppingProject
//
//  Created by Furkan BAYIR on 2.05.26.
//

import SwiftUI
import Combine

class ShoppingListViewModel: ObservableObject {

    @Published var items: [Item] = [
        Item(name: "Milk"),
        Item(name: "Bread")
    ]

    @Published var newItemName: String = ""

    func addItem() {
        if !newItemName.isEmpty {
            items.append(Item(name: newItemName))
            newItemName = ""
        }
    }

    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }
}
