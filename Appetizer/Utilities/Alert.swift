//
//  Alert.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/10/25.
//

import SwiftUI

struct AlertItem: Identifiable {
    let id = UUID()
    let title: Text
    let message: Text
    let dismissButton: Alert.Button
}

struct AlertContext {
     static let invalidData  = AlertItem(title: Text("Server Error"),
                                               message: Text("The data received from the server was invalid. Please contact support"),
                                               dismissButton: .default(Text("OK")))
    
    static let invalidResponse  = AlertItem(title: Text("Server Error"),
                                               message: Text("Invalid response from the server. Please try again later or contact support"),
                                               dismissButton: .default(Text("OK")))
    
    static let invalidURL       = AlertItem(title: Text("Server Error"),
                                               message: Text("There was an issue connecting to the server. If this persists, please contat support"),
                                               dismissButton: .default(Text("OK")))
    
    static let unableToComplete = AlertItem(title: Text("Server Error"),
                                               message:Text("Unable to complete your request at this time. Please check your internet connection"),
                                               dismissButton: .default(Text("OK")))
    
    static let invalidForm = AlertItem(title: Text("Empty Form"),
                                               message:Text("Must fill in All Form Items"),
                                               dismissButton: .default(Text("OK")))
    
    static let invalidEmail = AlertItem(title: Text("Invalid Email"),
                                               message:Text("Please ensure email is correct"),
                                               dismissButton: .default(Text("OK")))
    
    static let userSaveSuccess = AlertItem(title: Text("Profile Saved"),
                                               message:Text("Your profile information was saved"),
                                               dismissButton: .default(Text("OK")))
    
    static let invalidUserData = AlertItem(title: Text("Profile Error"),
                                               message:Text("There was an error saving or retrieving your profile."),
                                               dismissButton: .default(Text("OK")))
}
