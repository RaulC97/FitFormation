//
//  FitFormationApp.swift
//  FitFormation
//
//  Created by Raul Chavez on 11/19/24.
//

import SwiftUI
import FirebaseCore

@main
struct FitFormationApp: App {
    
    @State private var authManager: AuthManager
    
    
    init() {
        FirebaseApp.configure()
        authManager = AuthManager()
    }
    
    var body: some Scene {
        WindowGroup {
            
            if authManager.user != nil {
                if authManager.role == "instructor" {
                    
                    NavigationStack {
                        InstructorLoginView()
                            .environment(authManager)
                    }
                } else {
                    if authManager.role == "client" {
                        NavigationStack {
                            ClientLoginView()
                                .environment(authManager)
                            
                        }
                    }
                    
                }
                
            } else {
                
                ContentView()
                    .environment(authManager)
            }
        }
    }
}
