//
//  GalleryNetworkService.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 27.01.2026.
//

import Foundation

protocol ServiceProtocol {
    func fetchPaintings() async throws -> [Painting]
    func fetchAuthors() async throws -> [Author]
    func fetchPopular() async throws -> [Painting]
    func fetchFacts() async throws -> [Fact]
    func searchPaintings(query: String) async throws -> [Painting]
}

class GalleryNetworkService: ServiceProtocol {
    private let client = APIClient()
    
    func fetchPaintings() async throws -> [Painting] {
        return try await client.request(path: "/gallery")
    }
    
    func fetchAuthors() async throws -> [Author] {
        return try await client.request(path: "/authors")
    }
    
    func fetchPopular() async throws -> [Painting] {
        return try await client.request(path: "/popular")
    }
    
    func fetchFacts() async throws -> [Fact] {
        return try await client.request(path: "/facts")
    }
    
    func searchPaintings(query: String) async throws -> [Painting] {
        let queryItem = URLQueryItem(name: "text", value: query)
        return try await client.request(path: "/gallery", queryItems: [queryItem])
    }
}
