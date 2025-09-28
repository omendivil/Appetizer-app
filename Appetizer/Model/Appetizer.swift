//
//  Appetizer.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/8/25.
//

import Foundation

struct Appetizer: Decodable, Identifiable {
    let id: Int
    let name: String
    let description: String
    let price: Double
    let imageURL: String
    let protein: Int
    let carbs: Int
    let calories: Int
}

struct AppetizerResponse: Decodable {
    let request: [Appetizer]
}

struct MockData {
    
    static let orderItemOne = Appetizer(id: 001,
                                             name: "test app 1",
                                             description: "this is the description this is the description this is the description this is the description this is the description this is the description",
                                             price: 45.00, imageURL: "steak",
                                             protein: 45,
                                             carbs: 12,
                                             calories: 1000)
    
    static let orderItemTwo = Appetizer(id: 002,
                                             name: "test app 2",
                                             description: "this is the description this is the description this is the description this is the description this is the description this is the description",
                                             price: 45.00, imageURL: "steak",
                                             protein: 45,
                                             carbs: 12,
                                             calories: 1000)
    
    
    static let orderItemThree = Appetizer(id: 003,
                                             name: "test app  3",
                                             description: "this is the description this is the description this is the description this is the description this is the description this is the description",
                                             price: 45.00, imageURL: "steak",
                                             protein: 45,
                                             carbs: 12,
                                             calories: 1000)
    
    static let orderItems = [orderItemOne,orderItemTwo, orderItemThree]
   
}
