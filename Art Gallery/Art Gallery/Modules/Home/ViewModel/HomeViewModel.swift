//
//  HomeViewModel.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 28.01.2026.
//

import Observation

@MainActor
@Observable
final class HomeViewModel {
    var popularPaintings: [Painting] = []
    var facts: [Fact] = []
    var state: StateModel = .firstLaunch
    
    private let service: ServiceProtocol
    
    init(service: ServiceProtocol) {
        self.service = service
    }
    
    func loadContent() async {
        state = .loading
        do {
            async let paintingsTask = service.fetchPaintings()
            async let factsTask = service.fetchFacts()
            let (fetchedPaintings, fetchedFacts) = try await (paintingsTask, factsTask)
            self.popularPaintings = fetchedPaintings
            self.facts = fetchedFacts
            state = .success
        } catch let error {
            print("Ошибка в HomeViewModel: \(error)")
            state = .error
        }
    }
}
