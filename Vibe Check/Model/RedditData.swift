//
//  RedditData.swift
//  Vibe Check
//
//  Created by Can 🚀 on 4.03.2026.
//

import Foundation

struct RedditData: Codable {
    let data: RedditMainData
}

struct RedditMainData: Codable {
    let children: [RedditChildren]
}

struct RedditChildren: Codable {
    let data: PostDetail
}

struct PostDetail: Codable {
    let title: String
    let selftext: String
}
