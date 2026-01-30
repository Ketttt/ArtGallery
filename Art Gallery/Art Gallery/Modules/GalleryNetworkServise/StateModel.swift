//
//  StateModel.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 28.01.2026.
//

enum StateModel: Equatable {
    case firstLaunch
    case loading
    case error
    case success
    
    static func == (lhs: StateModel, rhs: StateModel) -> Bool {
        switch (lhs, rhs) {
        case (.firstLaunch, .firstLaunch), (.loading, .loading), (.success, .success):
            return true
        case (.error, .error):
            return true
        default:
            return false
        }
    }
}
