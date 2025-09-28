//
//  OrderView.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/11/25.
//

import SwiftUI

struct OrderView: View {
    @EnvironmentObject var order: Order
    
    var body: some View {
        ZStack {
            VStack {
                List {
                    ForEach(order.items) { appetizer in
                        ListCellView(appetizer: appetizer)
                    }
                    .onDelete(perform: order.deleteItems)
                }
                .listStyle(PlainListStyle())
                
                Button {
                    print("order Placed")
                } label: {
                    Text("$\(order.totalPrice, specifier: "%.2f") - Place Order")
                }
                .modifier(StandardButtonStyle())
                .padding(.bottom, 25)
            }
            
            if order.items.isEmpty {
                EmptyStates(imageName: "empty", message: "this is our test message. \n Im making it a little longer on purpose")
            }
        }
        .navigationTitle("Orders")
    }
}

#Preview {
    OrderView()
        .environmentObject(Order())
}
