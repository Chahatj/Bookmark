//
//  BookmarkDetailView.swift
//  Bookmark
//
// Created by Chahat Jain on 29/06/26.
//

import SwiftUI

struct BookmarkDetailView: View {
    @Bindable var store: BookmarkStore
    let bookmark: Bookmark
    @Binding var path: NavigationPath

    private var liveBookmark: Bookmark {
        store.bookmark(id: bookmark.id) ?? bookmark
    }

    var body: some View {
        List {
            Section {
                LabeledContent("URL", value: liveBookmark.url)
                    .textSelection(.enabled)
                LabeledContent("Tag", value: liveBookmark.tag)
            }

            Section(String(localized: "reading_status_section")) {
                Toggle(isOn: favoriteBinding) {
                    Label("Favorite", systemImage: liveBookmark.isFavorite ? "star.fill" : "star")
                }
                .accessibilityHint(String(localized: "favorite_toggle_hint"))

                Toggle(isOn: readBinding) {
                    Label(
                        String(localized: "mark_as_read"),
                        systemImage: liveBookmark.isRead ? "checkmark.circle.fill" : "circle"
                    )
                }
            }

            if !liveBookmark.notes.isEmpty {
                Section("Notes preview") {
                    Text(liveBookmark.notes)
                        .foregroundStyle(.secondary)
                }
            }

            Section {
                Button {
                    path.append(BookmarkRoute.notes(liveBookmark.id))
                } label: {
                    Label("Notes & reading settings", systemImage: "note.text")
                }
            }
        }
        .navigationTitle(liveBookmark.title)
        .navigationBarTitleDisplayMode(.large)
    }

    private var favoriteBinding: Binding<Bool> {
        Binding(
            get: { liveBookmark.isFavorite },
            set: { store.setFavorite(id: bookmark.id, isFavorite: $0) }
        )
    }

    private var readBinding: Binding<Bool> {
        Binding(
            get: { liveBookmark.isRead },
            set: { store.setRead(id: bookmark.id, isRead: $0) }
        )
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    let store = BookmarkStore()
    NavigationStack {
        BookmarkDetailView(
            store: store,
            bookmark: store.bookmarks[0],
            path: $path
        )
    }
}
