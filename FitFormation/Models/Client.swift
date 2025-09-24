//
//  Client.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/2/24.
//

import SwiftUI

struct Client: Hashable{
    
    var id: String
    var firstName: String
    var lastName: String
    var fullName: String {
        return "\(firstName) \(lastName)"
    }
    var phoneNumber: String
    var email: String
    var workouts: [Template]
}

