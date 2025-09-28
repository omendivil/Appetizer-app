//
//  ContentView.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/8/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var order : Order
    
    var body: some View {
        TabView {
           ListView()
                .tabItem {Label("Home", systemImage: "house")}
            AccountView()
                .tabItem{Label("Account", systemImage: "person")}
            OrderView()
                .tabItem{Label("Order", systemImage: "bag")}
                .badge(order.items.count)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(Order())
}
