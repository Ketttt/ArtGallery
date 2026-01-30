//
//  FactView.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 29.01.2026.
//

import SwiftUI

struct FactView: View {
    let facts: [Fact]
    @State private var currentIndex = 0
    private let timer = Timer.publish(every: 6, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack(spacing: 10) {
                Image(systemName: "lightbulb.fill")
                    .foregroundColor(.orange)
                Text("Did you know?")
                    .font(.cinzel(size: 18, weight: .bold))
            }
            
            if !facts.isEmpty {
                Text(facts[currentIndex].text)
                    .font(.system(size: 16, weight: .light))
                    .italic()
                    .lineSpacing(4)
                    .foregroundStyle(.secondary)
                    .id(currentIndex)
                    .transition(.asymmetric(
                        insertion: .opacity.combined(with: .move(edge: .trailing)),
                        removal: .opacity.combined(with: .move(edge: .leading))
                    ))
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.white.opacity(0.6))
                .shadow(color: .black.opacity(0.03), radius: 10, y: 5)
        )
        .onReceive(timer) { _ in
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                currentIndex = (currentIndex + 1) % facts.count
            }
        }
    }
}
