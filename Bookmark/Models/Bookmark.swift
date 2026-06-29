//
//  Bookmark.swift
//  Bookmark
//
// Created by Chahat Jain on 29/06/26.
//

import Foundation

struct Bookmark: Identifiable, Hashable {
    let id: Int
    var title: String
    var url: String
    var tag: String
    var isFavorite: Bool
    var isRead: Bool
    var notes: String

    var domain: String {
        URL(string: url)?.host ?? url
    }
}
