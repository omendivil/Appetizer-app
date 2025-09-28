//
//  AppetizerApp.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/8/25.
//

import SwiftUI

@main
struct AppetizerApp: App {
    var order = Order()
    
    var body: some Scene {
        WindowGroup {
            ContentView().environmentObject(order)
        }
    }
}
