//
//  User.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/11/25.
//

import Foundation


struct User: Codable {
    var firstName = ""
    var lastName = ""
    var email  = ""
    var birthdate = Date()
    var extraNapkins = false
    var frequentRefills = false
}
