//
//  Painting.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 27.01.2026.
//

import SwiftUI

struct Painting: Decodable, Equatable, Identifiable {
    static func == (lhs: Painting, rhs: Painting) -> Bool {
        lhs.id == rhs.id
    }
    
    let id: String
    let title: String
    let author: Author
    let year: Int
    let imageUrl: String
    let isFavorite: Bool
    let isPopular: Bool
    
    enum CodingKeys: String, CodingKey {
        case id, title, year, author
        case imageUrl = "image_url"
        case isFavorite = "is_favorite"
        case isPopular = "is_popular"
    }
}
