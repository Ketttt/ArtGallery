//
//  Font+Extension.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 28.01.2026.
//

import SwiftUI

extension Font {
    static func cinzel(size: CGFloat, weight: Font.Weight = .regular) -> Font {
        switch weight {
        case .bold:
            return .custom("CinzelRoman-Bold", size: size)
        case .black:
            return .custom("CinzelRoman-Black", size: size)
        default:
            return .custom("Cinzel-Regular", size: size)
        }
    }
}
