//
//  Author.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 30.01.2026.
//

struct Author: Decodable, Equatable {
    let id: String
    let name: String
    let birthYear: Int
    let country: String
    let portrait: String
    
    enum CodingKeys: String, CodingKey {
        case id, name, country, portrait
        case birthYear = "birth_year"
    }
}
