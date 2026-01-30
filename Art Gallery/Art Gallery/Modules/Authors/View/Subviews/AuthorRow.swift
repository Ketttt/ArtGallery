//
//  AuthorRow.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 30.01.2026.
//

import SwiftUI

struct AuthorRow: View {
    let author: Author
    
    var body: some View {
        HStack(spacing: 20) {
            AsyncImage(url: URL(string: author.portrait)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Circle().fill(Color.gray.opacity(0.2))
            }
            .frame(width: 80, height: 80)
            .clipShape(Circle())
            .overlay(Circle().stroke(Color.orange.opacity(0.5), lineWidth: 2))
            .shadow(radius: 4)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(author.name)
                    .font(.cinzel(size: 18))
                    .foregroundColor(.black.opacity(0.8))
                
                Text("\(author.country), b. \(String(author.birthYear))")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .italic()
            }
            
            Spacer()
        }
        .padding()
        .background(Color.white.opacity(0.6))
        .cornerRadius(15)
        .padding(.vertical, 4)
    }
}
