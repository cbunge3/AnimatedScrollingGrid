//
//  AnimatedBeerGrid.swift
//  Sippd
//
//  Created by Cory Bunge on 10/16/25.
//

import SwiftUI

struct AnimatedBeerGrid: View {
    // All available beer images
    private let beerImages: [ImageResource] = [
        .beer1, .beer2, .beer3, .beer4, .beer5,
        .beer6, .beer7, .beer8, .beer9, .beer10, .budLightV2
    ]
    
    // Animation states for each row
    @State private var offsetRow1: CGFloat = 0
    @State private var offsetRow2: CGFloat = 0
    @State private var offsetRow3: CGFloat = 0
    @State private var offsetRow4: CGFloat = 0
    
    // Computed properties for row content
    private var row1Images: [ImageResource] {
        [.beer1, .beer2, .beer3, .beer4, .beer5, .beer6, .beer7,.budLightV2]
    }
    
    private var row2Images: [ImageResource] {
        [.beer8, .beer9, .beer10, .budLightV2,.beer1, .beer3, .beer5, .beer7]
    }
    
    private var row3Images: [ImageResource] {
        [.beer2, .beer4, .beer6, .beer8, .beer10, .beer3, .beer9]
    }
    
    private var row4Images: [ImageResource] {
        [.budLightV2,.beer5, .beer1, .beer7, .beer2, .beer9, .beer4, .beer6]
    }
    
    var body: some View {
        VStack(spacing: 16) {
            // Row 1 - Scrolls left
            ScrollingRow(images: row1Images, offset: offsetRow1, reversed: false)
            
            // Row 2 - Scrolls right (opposite direction)
            ScrollingRow(images: row2Images, offset: offsetRow2, reversed: true)
            
            // Row 3 - Scrolls left
            ScrollingRow(images: row3Images, offset: offsetRow3, reversed: false)
            
            // Row 4 - Scrolls right (opposite direction)
            ScrollingRow(images: row4Images, offset: offsetRow4, reversed: true)
        }
        .rotationEffect(.degrees(-45)) // Rotate entire grid 45 degrees
        .scaleEffect(1.4) // Scale up to fill corners
        .onAppear {
            startAnimations()
        }
    }
    
    // MARK: - Animation Logic
    private func startAnimations() {
        // Row 1: Medium speed (scrolls left)
        withAnimation(.linear(duration: 20).repeatForever(autoreverses: false)) {
            offsetRow1 = -calculateRowWidth(images: row1Images)
        }
        
        // Row 2: Slower speed (scrolls right)
        withAnimation(.linear(duration: 25).repeatForever(autoreverses: false)) {
            offsetRow2 = calculateRowWidth(images: row2Images)
        }
        
        // Row 3: Faster speed (scrolls left)
        withAnimation(.linear(duration: 15).repeatForever(autoreverses: false)) {
            offsetRow3 = -calculateRowWidth(images: row3Images)
        }
        
        // Row 4: Medium-fast speed (scrolls right)
        withAnimation(.linear(duration: 18).repeatForever(autoreverses: false)) {
            offsetRow4 = calculateRowWidth(images: row4Images)
        }
    }
    
    private func calculateRowWidth(images: [ImageResource]) -> CGFloat {
        // Each image is 100pt + 12pt spacing
        return CGFloat(images.count) * 112
    }
}

// MARK: - Scrolling Row Component
struct ScrollingRow: View {
    let images: [ImageResource]
    let offset: CGFloat
    var reversed: Bool = false
    
    var body: some View {
        HStack(spacing: 12) {
            // Reduce from 4 to 3 sets for better performance
            ForEach(0..<3, id: \.self) { setIndex in
                ForEach(images.indices, id: \.self) { index in
                    Image(images[index])
                        .resizable()
                        .renderingMode(.original)
                        .scaledToFill()
                        .frame(width: 100, height: 100)
                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .shadow(color: .black.opacity(0.2), radius: 6, x: 0, y: 3)
                        .id("\(setIndex)-\(index)")
                }
            }
        }
        .offset(x: reversed ? -offset : offset)
    }
}

#Preview {
    ZStack {
        Color.white
            .ignoresSafeArea()
        
        AnimatedBeerGrid()
    }
}
