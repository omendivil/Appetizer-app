//
//  NetworkManger.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/9/25.
//

import SwiftUI

actor NetworkManager {
    static let shared = NetworkManager()
    private let cache = URLCache.shared
    private let imageCache = NSCache<NSString, UIImage>()   // in-memory cache

    static let baseURL = "https://nenmaster.github.io/appetizers-api/"
    private let appetizerURL = baseURL + "appetizers.json"

    func getAppetizers() async throws -> [Appetizer] {
        guard let url = URL(string: appetizerURL) else {
            throw APError.invalidURL
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(AppetizerResponse.self, from: data).request
    }

    func downloadImage(fromURLString urlString: String) async throws -> Image {
        guard let url = URL(string: urlString) else {
            throw APError.invalidURL
        }

        let key = urlString as NSString

        // 1. Memory cache (fastest)
        if let cachedImage = imageCache.object(forKey: key) {
            return Image(uiImage: cachedImage)
        }

        let request = URLRequest(url: url)

        // 2. Disk cache (URLCache)
        if let cachedResponse = cache.cachedResponse(for: request),
           let uiImage = UIImage(data: cachedResponse.data) {
            imageCache.setObject(uiImage, forKey: key) // promote to memory
            return Image(uiImage: uiImage)
        }

        // 3. Network (last resort)
        let (data, response) = try await URLSession.shared.data(for: request)
        let cachedData = CachedURLResponse(response: response, data: data)
        cache.storeCachedResponse(cachedData, for: request)

        guard let uiImage = UIImage(data: data) else {
            throw APError.invalidData
        }

        imageCache.setObject(uiImage, forKey: key)
        return Image(uiImage: uiImage)
    }
}
