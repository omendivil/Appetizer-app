//
//  CustomModifier.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/11/25.
//

import SwiftUI

struct StandardButtonStyle: ViewModifier {
    
    func body(content: Content) -> some View {
        content
            .buttonStyle(.bordered)
            .tint(.blue)
            .controlSize(.large)
    }
    
}


