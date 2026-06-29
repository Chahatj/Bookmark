import Foundation
import Observation

@Observable
final class BookmarkStore {
    var bookmarks: [Bookmark]

    init(bookmarks: [Bookmark] = BookmarkStore.sampleBookmarks) {
        self.bookmarks = bookmarks
    }

    func bookmark(id: Int) -> Bookmark? {
        bookmarks.first { $0.id == id }
    }

    func setFavorite(id: Int, isFavorite: Bool) {
        guard let index = bookmarks.firstIndex(where: { $0.id == id }) else { return }
        bookmarks[index].isFavorite = isFavorite
    }

    func setRead(id: Int, isRead: Bool) {
        guard let index = bookmarks.firstIndex(where: { $0.id == id }) else { return }
        bookmarks[index].isRead = isRead
    }

    func updateNotes(id: Int, notes: String) {
        guard let index = bookmarks.firstIndex(where: { $0.id == id }) else { return }
        bookmarks[index].notes = notes
    }

    var tags: [String] {
        Array(Set(bookmarks.map(\.tag))).sorted()
    }

    func bookmarks(in tag: String) -> [Bookmark] {
        bookmarks.filter { $0.tag == tag }
    }

    private static let sampleBookmarks: [Bookmark] = [
        Bookmark(id: 1, title: "Article 1", url: "https://example.com/1", tag: "Reading", isFavorite: true, isRead: false, notes: "Note 1"),
        Bookmark(id: 2, title: "Article 2", url: "https://example.com/2", tag: "Reading", isFavorite: false, isRead: true, notes: ""),
        Bookmark(id: 3, title: "Article 3", url: "https://example.com/3", tag: "Reading", isFavorite: false, isRead: false, notes: "Note 3"),
        Bookmark(id: 4, title: "Doc 1", url: "https://example.com/4", tag: "Work", isFavorite: false, isRead: false, notes: "Note 4"),
        Bookmark(id: 5, title: "Doc 2", url: "https://example.com/5", tag: "Work", isFavorite: true, isRead: true, notes: "Note 5"),
        Bookmark(id: 6, title: "Doc 3", url: "https://example.com/6", tag: "Work", isFavorite: false, isRead: false, notes: ""),
    ]
}
