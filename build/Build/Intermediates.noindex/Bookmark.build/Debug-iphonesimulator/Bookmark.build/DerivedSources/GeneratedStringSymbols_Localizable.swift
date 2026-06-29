// 
// GeneratedStringSymbols_Localizable.swift
// Auto-Generated symbols for localized strings defined in “Localizable.xcstrings”.
// 

import Foundation

#if SWIFT_PACKAGE
private nonisolated let resourceBundle = Foundation.Bundle.module
@available(macOS 13, iOS 16, tvOS 16, watchOS 9, *)
private nonisolated let resourceBundleDescription = LocalizedStringResource.BundleDescription.atURL(resourceBundle.bundleURL)
#else

private class ResourceBundleClass {}
@available(macOS 13, iOS 16, tvOS 16, watchOS 9, *)
private nonisolated let resourceBundleDescription = LocalizedStringResource.BundleDescription.forClass(ResourceBundleClass.self)
#endif

@available(macOS 13, iOS 16, tvOS 16, watchOS 9, *)
nonisolated extension LocalizedStringResource {
    /**
     Localized string for key “bookmarks_title” in table “Localizable.xcstrings”.
     */
    static var bookmarksTitle: LocalizedStringResource {
        LocalizedStringResource("bookmarks_title", table: "Localizable", bundle: resourceBundleDescription)
    }

    /**
     Localized string for key “favorite_toggle_hint” in table “Localizable.xcstrings”.
     */
    static var favoriteToggleHint: LocalizedStringResource {
        LocalizedStringResource("favorite_toggle_hint", table: "Localizable", bundle: resourceBundleDescription)
    }

    /**
     Localized string for key “mark_as_read” in table “Localizable.xcstrings”.
     */
    static var markAsRead: LocalizedStringResource {
        LocalizedStringResource("mark_as_read", table: "Localizable", bundle: resourceBundleDescription)
    }

    /**
     Localized string for key “reading_status_section” in table “Localizable.xcstrings”.
     */
    static var readingStatusSection: LocalizedStringResource {
        LocalizedStringResource("reading_status_section", table: "Localizable", bundle: resourceBundleDescription)
    }
}