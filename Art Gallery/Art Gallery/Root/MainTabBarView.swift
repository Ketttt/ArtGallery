//
//  MainTabBarView.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 27.01.2026.
//

import SwiftUI

struct MainTabBarView: View {
    @State private var activeTab: CustomTab = .home
    private let service: ServiceProtocol
    @State private var homeViewModel: HomeViewModel
    @State private var galleryModel: GalleryViewModel
    @State private var authorsModel: AuthorsViewModel
    
    init(service: ServiceProtocol) {
        self.service = service
        self._homeViewModel = State(initialValue: HomeViewModel(service: service))
        self._galleryModel = State(initialValue: GalleryViewModel(service: service))
        self._authorsModel = State(initialValue: AuthorsViewModel(service: service))
    }
    
    var body: some View {
        TabView(selection: $activeTab) {
            Tab.init(value: .home) {
                HomeView(viewModel: homeViewModel)
                    .toolbarVisibility(.hidden, for: .tabBar)
            }
            
            Tab.init(value: .gallery) {
                GalleryView(viewModel: galleryModel)
                    .toolbarVisibility(.hidden, for: .tabBar)
            }
            
            Tab.init(value: .authors) {
                AuthorsView(viewModel: authorsModel)
                    .toolbarVisibility(.hidden, for: .tabBar)
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            CustomTabBarView()
                .padding(.horizontal, 20)
        }
    }
}

extension MainTabBarView {
    @ViewBuilder
    func CustomTabBarView() -> some View {
        GlassEffectContainer(spacing: 10) {
            HStack(spacing: 10) {
                GeometryReader {
                    CustomTabBar(size: $0.size, activeTab: $activeTab)
                        .overlay {
                            HStack(spacing: 0){
                                ForEach(CustomTab.allCases, id: \.rawValue) { tab in
                                    VStack(spacing: 3) {
                                        Image(systemName: tab.symbols)
                                            .font(.title3)
                                        Text(tab.rawValue)
                                            .font(.system(size: 10))
                                            .fontWeight(.medium)
                                    }
                                    .symbolVariant(.fill)
                                    .foregroundStyle(activeTab == tab ? .primary : .quaternary)
                                    .frame(maxWidth: .infinity)
                                }
                            }
                            .animation(.easeInOut(duration: 0.55), value: activeTab)
                        }
                        .glassEffect(.regular.interactive(), in: .capsule)
                }
            }
        }
        .frame(height: 55)
    }
}
