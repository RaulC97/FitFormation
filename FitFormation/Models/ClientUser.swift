//
//  ClientUser.swift
//  FitFormation
//
//  Created by Raul Chavez on 11/30/24.
//

import SwiftUI

struct ClientUser: Hashable,Identifiable, Codable  {
    var id: String
    var email: String
    var password: String
    var firstName: String
    var lastName: String
    var phoneNumber: String
    var fullName: String {
        return "\(firstName) \(lastName)"
    }
    var instructorId: String
    var instructorFullName: String
    
    init(id:String = "", email:String,password: String, firstName:String, lastName:String, instructorId: String, instructorFullName: String, phoneNumber:String) {
        
        self.id = id
        self.email = email
        self.password = password
        self.firstName = firstName
        self.lastName = lastName
        self.phoneNumber = phoneNumber
        self.instructorId = instructorId
        self.instructorFullName = instructorFullName
        
    }
    
    
}

