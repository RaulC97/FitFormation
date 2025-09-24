//
//  InstructorUser.swift
//  FitFormation
//
//  Created by Raul Chavez on 11/30/24.
//

import SwiftUI

struct InstructorUser: Hashable, Identifiable, Codable {
    
    var id: String
    var email: String
    var password: String
    var firstName: String
    var lastName: String
    var phoneNumber: String
    var fullName: String {
        return "\(firstName) \(lastName)"
    }
    
    let clients: [String]
    
    
    init(id: String = "", email: String,password: String, firstName: String, lastName: String, clients: [String] = [], phoneNumber: String) {
        
        self.id = id
        self.email = email
        self.password = password
        self.firstName = firstName
        self.lastName = lastName
        self.clients = clients
        self.phoneNumber = phoneNumber
        
    }
    
    
}

