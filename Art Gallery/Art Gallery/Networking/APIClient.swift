//
//  APIClient.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 27.01.2026.
//

import Foundation

enum NetworkError: Error {
    case decodingError(Error)
    case emptyURL
    case serverError(Int)
    case invalidResponse
}

struct APIClient {
    static let baseURL = "http://localhost:8080"
    
    func request<T: Decodable>(path: String, queryItems: [URLQueryItem] = []) async throws -> T {
        var components = URLComponents(string: Self.baseURL + path)
        components?.queryItems = queryItems.isEmpty ? nil : queryItems
        
        guard let url = components?.url else { throw  NetworkError.emptyURL }
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.serverError(httpResponse.statusCode)
        }
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingError(error)
        }
    }
}
