//
//  Instructor.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/2/24.
//

import SwiftUI

struct Instructor{
    
    var id: String
    var firstName: String
    var lastName: String
    var fullName: String {
        return "\(firstName) \(lastName)"
    }
    var phoneNumber: String
    var email: String
}

