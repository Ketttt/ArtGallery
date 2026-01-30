//
//  CustomTab.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 28.01.2026.
//

enum CustomTab: String, CaseIterable {
    case home = "Home"
    case gallery = "Gallery"
    case authors = "Authors"
    
    var symbols: String {
        switch self {
        case .home:
            "house"
        case .gallery:
            "paintbrush"
        case .authors:
            "person.3"
        }
    }
    
    var actionSymbols: String {
        switch self {
        case .home:
            "house.fill"
        case .gallery:
            "paintbrush.fill"
        case .authors:
            "person.3.fill"
        }
    }
    
    var index: Int {
        Self.allCases.firstIndex(of: self) ?? 0
    }
}
