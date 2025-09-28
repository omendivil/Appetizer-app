//
//  LoadingView.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/11/25.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()
            
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                .scaleEffect(2)
        }
    }
}

#Preview {
    LoadingView()
}
