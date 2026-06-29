//
//  ContentView.swift
//  Bookmark
//
// Created by Chahat Jain on 29/06/26.
//

import SwiftUI

struct ContentView: View {
    @State private var store = BookmarkStore()

    var body: some View {
        BookmarkListView(store: store)
    }
}

#Preview {
    ContentView()
}
 
