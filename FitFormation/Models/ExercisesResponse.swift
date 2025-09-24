//
//  ExercisesResponse.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/4/24.
//

import SwiftUI

//struct ExercisesResponse: Codable {
//    
//    let data: [Exercise]
//}

struct Exercise: Codable, Hashable, Equatable {
    
    let name: String
    let muscle: String
    let instructions: String
    
    
}

extension Exercise {
    static var mocked: [Exercise] {
        guard let jsonUrl = Bundle.main.url(forResource: "FitFormationMock", withExtension: "json") else {
            fatalError("Could not find FitFormationMock.json in the bundle.")
        }
        
        guard let data = try? Data(contentsOf: jsonUrl) else {
            fatalError("Could not load data from FitFormationMock.json.")
        }
        
        do {
            let exercises = try JSONDecoder().decode([Exercise].self, from: data)
            return exercises
        } catch {
            fatalError("Failed to decode Exercise from JSON: \(error)")
        }
    }
}
