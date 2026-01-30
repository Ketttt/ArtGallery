//
//  GalleryView.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 27.01.2026.
//

import SwiftUI

struct GalleryView: View {
    var viewModel: GalleryViewModel
    @State private var searchText = ""
    
    let columns = [
        GridItem(.flexible(), spacing: 20),
        GridItem(.flexible(), spacing: 20)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("The Collection")
                        .font(.cinzel(size: 32))
                        .padding(.horizontal, 16)
                    
                    LazyVGrid(columns: columns, spacing: 25) {
                        ForEach(viewModel.paintings, id: \.id) { painting in
                            SmallGalleryCard(painting: painting)
                        }
                    }
                    .padding(.horizontal, 16)
                }
                .padding(.top, 20)
                .contentShape(Rectangle())
                .onTapGesture {
                    hideKeyboard()
                }
            }
            .padding(.bottom, 80)
            .scrollDismissesKeyboard(.immediately)
            .background(Color.baseColor)
            .safeAreaPadding(.horizontal, 10).scrollIndicators(.hidden)
            .onChange(of: searchText) { oldValue, newValue in
                Task {
                    await viewModel.searchPaintings(query: newValue)
                }
            }
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.large)
        .searchable(text: $searchText,
                    placement: .navigationBarDrawer(displayMode: .automatic),
                    prompt: "Search by title..."
        )
        .task {
            await viewModel.fetchPaintings()
        }
    }
}
