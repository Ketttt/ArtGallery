//
//  SmallGalleryCard.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 30.01.2026.
//

import SwiftUI

struct SmallGalleryCard: View {
    let painting: Painting
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            AsyncImage(url: URL(string: painting.imageUrl)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Rectangle().fill(Color.gray.opacity(0.1))
            }
            .frame(minWidth: 0, maxWidth: .infinity)
            .frame(height: 250)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .contentShape(Rectangle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(painting.title)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.black.opacity(0.8))
                    .lineLimit(1)
                
                Text(painting.author.name)
                    .font(.system(size: 12, weight: .light))
                    .italic()
                    .foregroundColor(.orange)
            }
            .padding(.horizontal, 4)
        }
    }
}
