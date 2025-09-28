//
//  APButton.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/10/25.
//

import SwiftUI

struct APButton: View {
    let title: LocalizedStringKey
    
    var body: some View {
        VStack {
            Text(title)
                .foregroundStyle(Color(.white))
                .bold()
        }
        .frame(width: 250, height: 50)
        .background(Color(.black))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    APButton(title: "test")
}
