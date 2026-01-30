//
//  HomeView.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 28.01.2026.
//

import SwiftUI

struct HomeView: View {
    
    var viewModel: HomeViewModel
    @State private var isRotationEnabled: Bool = true
    @State private var showsIndicator: Bool = false
    
    var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    headerSection
                    
                    featuredTitleSection
                        .padding(.top, 30)
                        .padding([.horizontal, .bottom], 16)
                    
                    GeometryReader {
                        let size = $0.size
                        
                        ScrollView(.horizontal) {
                            HStack(spacing: 0) {
                                ForEach(viewModel.popularPaintings, id: \.id) { item in
                                    CardView(item)
                                        .padding(.horizontal, 65)
                                        .frame(width: size.width)
                                        .visualEffect { content, geometryProxy in
                                            content
                                                .scaleEffect(scale(geometryProxy, scale: 0.1),
                                                             anchor: .trailing)
                                                .rotationEffect(rotation(geometryProxy, rotation:
                                                                            isRotationEnabled ? 5 : 0))
                                                .offset(x: minX(geometryProxy))
                                                .offset(x: excessMinX(geometryProxy, offset:
                                                                        isRotationEnabled ? 8 : 10))
                                        }
                                        .zIndex(viewModel.popularPaintings.zIndex(item))
                                }
                            }
                            .padding(.vertical, 15)
                        }
                        .scrollTargetBehavior(.paging)
                        .scrollIndicators(showsIndicator ? .visible : .hidden)
                        .scrollIndicatorsFlash(trigger: showsIndicator)
                    }
                    .frame(height: 410)
                    .animation(.snappy, value: isRotationEnabled)
                    .padding(.bottom, 30)
                    .redacted(reason: viewModel.state == .loading ? .placeholder : [])
                    
                    if !viewModel.facts.isEmpty {
                        FactView(facts: viewModel.facts)
                            .padding(.horizontal, 16)
                            .padding(.bottom, 30)
                            .redacted(reason: viewModel.state == .loading ? .placeholder : [])
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                
                .task {
                    Task {
                        await viewModel.loadContent()
                    }
                }
            }
            .background(Color.baseColor)
        }
    }
    
    
    @ViewBuilder
    nonisolated func CardView(_ item: Painting) -> some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 25)
                .fill(LinearGradient(
                    colors: [Color.gray.opacity(0.3), Color.gray.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
            
            AsyncImage(url: URL(string: item.imageUrl)) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                case .failure, .empty:
                    Color.clear
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 300, height: 400)
            .clipShape(RoundedRectangle(cornerRadius: 25))
            
            LinearGradient(
                colors: [.black.opacity(0.8), .black.opacity(0.4), .clear],
                startPoint: .bottom,
                endPoint: .center
            )
            .clipShape(RoundedRectangle(cornerRadius: 25))
            

            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.cinzel(size: 20, weight: .bold))
                    .lineLimit(2)
                
                Text(item.author.name)
                    .font(.system(size: 14, weight: .medium))
                    .textCase(.uppercase)
                    .tracking(1.2)
                    .foregroundStyle(.white.opacity(0.8))
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 20)
            .padding(.bottom, 25)
        }
        .frame(width: 300, height: 400)
    }
    
    private var headerSection: some View {
        Text("creative art for museum")
            .font(.cinzel(size: 44))
            .textCase(.uppercase)
            .lineLimit(2)
            .padding(.top, 15)
            .padding(.horizontal, 16)
    }
    
    private var featuredTitleSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Featured Artworks of the Month")
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(.secondary)
            
            Capsule()
                .fill(LinearGradient(colors: [.orange, .orange.opacity(0)], startPoint: .leading, endPoint: .trailing))
                .frame(width: 80, height: 3)
        }
        .padding(.horizontal, 16)
    }
    
    nonisolated func minX(_ proxy: GeometryProxy) -> CGFloat {
        let minX = proxy.frame(in: .scrollView(axis: .horizontal)).minX
        return minX < 0 ? 0 : -minX
    }
    
    nonisolated func Progress(_ proxy: GeometryProxy, limit: CGFloat = 2) -> CGFloat {
        let maxX = proxy.frame(in: .scrollView(axis: .horizontal)).maxX
        let width = proxy.bounds(of: .scrollView(axis: .horizontal))?.width ?? 0
        
        let progress = (maxX / width) - 1.0
        let cappedProgress = min(progress, limit)
        
        return cappedProgress
    }
    
    nonisolated func scale(_ proxy: GeometryProxy, scale: CGFloat = 0.1) -> CGFloat {
        let progress = Progress(proxy)
        
        return 1 - (progress * scale)
    }
    
    nonisolated func excessMinX(_ proxy: GeometryProxy, offset: CGFloat = 10) -> CGFloat {
        let progress = Progress(proxy)
        
        return progress * offset
    }
    
    nonisolated func rotation(_ proxy: GeometryProxy, rotation: CGFloat = 5) -> Angle {
        let progress = Progress(proxy)
        
        return .init(degrees: progress * rotation)
    }
}


extension [Painting] {
    func zIndex(_ item: Painting) ->CGFloat {
        if let i = firstIndex(where: {$0.id == item.id}){
            return CGFloat(count) - CGFloat(i)
        }
        return .zero
    }
}
