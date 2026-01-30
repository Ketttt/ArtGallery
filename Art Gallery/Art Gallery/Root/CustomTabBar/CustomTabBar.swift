//
//  CustomTabBar.swift
//  Art Gallery
//
//  Created by Katerina Ivanova on 28.01.2026.
//

import UIKit
import SwiftUI

struct CustomTabBar: UIViewRepresentable {
    var size: CGSize
    var barTint: Color = .gray.opacity(0.05)
    @Binding var activeTab: CustomTab
    
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }
    
    func makeUIView(context: Context) -> some UIView {
        let items = CustomTab.allCases.compactMap({ _ in ""})
        let control = UISegmentedControl(items: items)
        control.selectedSegmentIndex = 0
        
        DispatchQueue.main.async {
            
            for subview in control.subviews {
                if subview is UIImageView && subview != control.subviews.last {
                    subview.alpha = 0
                }
            }
        }
        
        control.selectedSegmentTintColor = UIColor(barTint)
        
        control.addTarget(context.coordinator, action: #selector(context.coordinator.tabSelected(_:)), for: .valueChanged)
        return control
    }
    
    func updateUIView(_ uiView: UIViewType, context: Context) { }
    
    
    func sizeThatFits(_ proposal: ProposedViewSize, uiView: UIViewType, context: Context) -> CGSize? {
        return size
    }
    
    class Coordinator: NSObject {
        var parent: CustomTabBar
        init(parent: CustomTabBar) {
            self.parent = parent
        }
        
        @objc func tabSelected(_ control: UISegmentedControl) {
            parent.activeTab = CustomTab.allCases[control.selectedSegmentIndex]
        }
    }
}
