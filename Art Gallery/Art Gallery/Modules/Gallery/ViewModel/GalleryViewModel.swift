//
//  GalleryViewModel.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 27.01.2026.
//

import Observation

@MainActor
@Observable
final class GalleryViewModel {
    var paintings: [Painting] = []
    var paintingsState: StateModel = .firstLaunch
    var searchState: StateModel = .firstLaunch
    
    private let service: ServiceProtocol
    private var searchTask: Task<Void, Never>?
    
    init(service: ServiceProtocol) {
        self.service = service
    }
    
    func fetchPaintings() async {
        paintingsState = .loading
        do {
            let result = try await service.fetchPaintings()
            paintings = result
            paintingsState = .success
        } catch {
            paintingsState = .error
        }
    }
    
    func searchPaintings(query: String) async {
        searchState = .loading
        guard query.count >= 3 else {
            if query.isEmpty {
                    await fetchPaintings()
                }
            return
        }
        searchTask?.cancel()
        searchTask = Task {
            do {
                try await Task.sleep(nanoseconds: 300_000_000)
                
                if !Task.isCancelled {
                    let result: [Painting] = try await service.searchPaintings(query: query)
                    print(result)
                    if !Task.isCancelled {
                        self.paintings = result
                    }
                }
                searchState = .success
            } catch {
                if !Task.isCancelled {
                    searchState = .error
                }
            }
        }
    }
}

