//
//  OrderModel.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/11/25.
//

import Foundation

final class OrderModel: ObservableObject {
    @Published var addItem: Bool = false
    @Published var appetizers: [Appetizer] = []
    @Published var selectedAppetizer: Appetizer?
}
