//
//  BookmarkListView.swift
//  Bookmark
//
// Created by Chahat Jain on 29/06/26.
//

import SwiftUI

struct BookmarkListView: View {
    @Bindable var store: BookmarkStore
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            List {
                ForEach(store.tags, id: \.self) { tag in
                    Section(tag) {
                        ForEach(store.bookmarks(in: tag)) { bookmark in
                            Button {
                                path.append(BookmarkRoute.detail(bookmark.id))
                            } label: {
                                BookmarkRow(bookmark: bookmark)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .navigationTitle(String(localized: "bookmarks_title"))
            .navigationDestination(for: BookmarkRoute.self) { route in
                switch route {
                case .detail(let id):
                    if let bookmark = store.bookmark(id: id) {
                        BookmarkDetailView(store: store, bookmark: bookmark, path: $path)
                    }
                case .notes(let id):
                    if let bookmark = store.bookmark(id: id) {
                        BookmarkNotesView(store: store, bookmark: bookmark)
                    }
                }
            }
        }
    }
}

private struct BookmarkRow: View {
    let bookmark: Bookmark

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(bookmark.title)
                    .font(.headline)
                    .foregroundStyle(.primary)
            }
            Spacer()
            if bookmark.isFavorite {
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
                    .accessibilityHidden(true)
            }
            if bookmark.isRead {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(.green)
                    .accessibilityHidden(true)
            }
            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .contentShape(Rectangle())
    }
}

#Preview {
    BookmarkListView(store: BookmarkStore())
}
