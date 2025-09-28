//
//  EmptyStates.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/11/25.
//

import SwiftUI

struct EmptyStates: View {
    let imageName: String
    let message: String
    
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()
            
            VStack {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                
                Text(message)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                    .padding()
            }
        }
    }
}

#Preview {
    EmptyStates(imageName: "empty", message: "This is our test message. \n Im making it a little longer on purpose")
}
