//
//  View+Extension.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 30.01.2026.
//

import SwiftUI

extension View {
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
