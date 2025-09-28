//
//  RemoteImage.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/11/25.
//

import SwiftUI

struct RemoteImage: View {
    @State private var image: Image? = nil
    let urlString: String

    var body: some View {
        ZStack {
            if let image = image {
                image.resizable()
            } else {
                Image("isofood").resizable()
            }
        }
        .task {
            do {
                image = try await NetworkManager.shared.downloadImage(fromURLString: urlString)
            } catch {
                // leaving nil so it goes to fallback image
            }
        }
    }
}

