//
//  ListCellView.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/8/25.
//

import SwiftUI

struct ListCellView: View {
    let appetizer: Appetizer

    var body: some View {
        HStack {
            RemoteImage(urlString: appetizer.imageURL)
                .frame(width: 120, height: 90)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            VStack(alignment: .leading, spacing: 5) {
                Text(appetizer.name)
                    .font(.title2)
                    .fontWeight(.medium)
                Text("$\(appetizer.price, specifier: "%.2f")")
                    .foregroundStyle(.secondary)
                    .fontWeight(.semibold)
            }
            .padding(.leading)
        }
    }
}

#Preview {
    ListCellView(appetizer: MockData.orderItemOne)
}
