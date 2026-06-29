# Bookmark

A local SwiftUI bookmarks app with a two-step `NavigationStack` flow: tag-grouped list → bookmark detail → notes and reading settings.

## Demo

GitHub does not play inline videos in README files, so each preview is a clickable thumbnail.

### iPhone

[![iPhone demo](demo/bookmark-iphone.png)](demo/bookmark.mov)

### iPad

[![iPad demo](demo/bookmark-ipad.png)](demo/bookmark-ipad.mov)

The demos show both navigation pushes, favorite/read toggles, and layout on small (iPhone) and large (iPad) simulators.

## Features

- Tag-grouped bookmark list with 6 sample bookmarks
- Typed navigation routes (`BookmarkRoute.detail` / `.notes`)
- Favorite and read toggles via `@Observable` store
- Localized strings (English + Spanish) via String Catalog
- Accessibility hint on the favorite toggle

## Route design

Each route case carries a stable bookmark `id` so `NavigationStack` can resolve destinations after store updates. Splitting detail and notes into separate cases keeps push depth explicit and supports future deep links to either screen.

```swift
enum BookmarkRoute: Hashable {
    case detail(Int)
    case notes(Int)
}
```

## Run

1. Open `Bookmark.xcodeproj` in Xcode
2. Run on an iPhone or iPad simulator
3. Tap a bookmark → detail → **Notes & reading settings**
4. For Spanish: **Settings → General → Language & Region → Español**, then relaunch
