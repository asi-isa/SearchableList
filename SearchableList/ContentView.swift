//
//  ContentView.swift
//  SearchableList
//
//  Created by isa on 06.09.25.
//

import SwiftUI

struct ContentView: View {
    @State private var searchText = ""
    private let items = ["Some", "Items", "Inside", "This", "List"]
    
    private var filteredItems: [String] {
        guard !searchText.isEmpty else { return items}
        
        return items.filter { $0.lowercased().contains(searchText.lowercased()) }
    }
    
    var body: some View {
        List(filteredItems, id: \.self) { item in
            Text(item)
        }
        .listStyle(.inset)
        .searchable(text: $searchText)
    }
}

#Preview {
    ContentView()
}
