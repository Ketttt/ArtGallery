//
//  AuthorsView.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 30.01.2026.
//

import SwiftUI

struct AuthorsView: View {
    var viewModel: AuthorsViewModel
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    
                    headerSection
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Legacy of Art")
                            .font(.cinzel(size: 14))
                            .foregroundColor(.orange)
                            .tracking(3)
                        
                        Text("Explore the lives and works of the great masters who shaped history.")
                            .font(.system(size: 18, weight: .light, design: .serif))
                            .italic()
                            .foregroundColor(.black.opacity(0.7))
                            .lineSpacing(5)
                        
                        Divider()
                            .padding(.top, 10)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 30)
                    
                    LazyVStack(spacing: 12) {
                        ForEach(viewModel.authors, id: \.id) { author in
                            NavigationLink(destination: Text("Details for \(author.name)")) {
                                AuthorRow(author: author)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 100)
                }
            }
            .background(Color.baseColor)
            
        }
        .task {
            await viewModel.fetchAuthors()
        }
    }
    
    private var headerSection: some View {
        Text("masters")
            .font(.cinzel(size: 44))
            .textCase(.uppercase)
            .lineLimit(2)
            .padding(.top, 15)
            .padding(.horizontal, 16)
    }
}
