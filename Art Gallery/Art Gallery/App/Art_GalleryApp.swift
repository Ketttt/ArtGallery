//
//  Art_GalleryApp.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 27.01.2026.
//

import SwiftUI

@main
struct Art_GalleryApp: App {
    
    let networkService = GalleryNetworkService()
    
    var body: some Scene {
        WindowGroup {
            MainTabBarView(service: networkService)
        }
    }
}
