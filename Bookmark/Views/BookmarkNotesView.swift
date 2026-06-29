//
//  BookmarkNotesView.swift
//  Bookmark
//
// Created by Chahat Jain on 29/06/26.
//

import SwiftUI

struct BookmarkNotesView: View {
    @Bindable var store: BookmarkStore
    let bookmark: Bookmark
    @State private var notes: String = ""
    @State private var fontSize: Double = 16

    var body: some View {
        Form {
            Section("Notes") {
                TextEditor(text: $notes)
                    .frame(minHeight: 120)
            }

            Section("Reading settings") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Preview font size: \(Int(fontSize)) pt")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Slider(value: $fontSize, in: 12...24, step: 1)
                }

                Text("Sample paragraph for reading comfort checks.")
                    .font(.system(size: fontSize))
                    .padding(.vertical, 4)
            }
        }
        .navigationTitle("Notes")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            notes = store.bookmark(id: bookmark.id)?.notes ?? bookmark.notes
        }
        .onChange(of: notes) { _, newValue in
            store.updateNotes(id: bookmark.id, notes: newValue)
        }
    }
}

#Preview {
    let store = BookmarkStore()
    NavigationStack {
        BookmarkNotesView(store: store, bookmark: store.bookmarks[0])
    }
}
