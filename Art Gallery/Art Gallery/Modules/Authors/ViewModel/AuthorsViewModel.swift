//
//  AuthorsViewModel.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 30.01.2026.
//

import Observation

@MainActor
@Observable
final class AuthorsViewModel {
    var authors: [Author] = []
    var state: StateModel = .firstLaunch
    
    private var service: ServiceProtocol
    
    init(service: ServiceProtocol) {
        self.service = service
    }
    
    func fetchAuthors() async {
        state = .loading
        do {
            self.authors = try await service.fetchAuthors()
            state = .success
        } catch {
            state = .error
        }
    }
}

