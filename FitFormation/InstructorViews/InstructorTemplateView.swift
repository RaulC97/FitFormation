//
//  InstructorTemplateView.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/2/24.
//

import SwiftUI

struct InstructorTemplateView: View {
    
    @Environment(AuthManager.self) var authManager
    @Binding var instructorUser: InstructorManager
    
    var body: some View {
        VStack {
            Text("Templates")
                .padding()
                .foregroundStyle(.white)
                .bold()
                .font(.largeTitle)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(.orange)
        
        
        // List off all templates the instructor has. If there is none, displays a message. Click on one of the templates will user to see details of the template such as name, description, exercises and sets/reps
        // can also create new templates
        NavigationStack {
            if instructorUser.templates.isEmpty {
                Text("No Templates available")
                NavigationLink(destination: InstructorNewTemplateView(authManager: _authManager, instructorUser: $instructorUser)) {
                    Text("Add new template")
                }
                Spacer()
            } else {
                Text("Here is your templates \(instructorUser.fullName)")

                List {
                    ForEach(instructorUser.templates, id: \.id) { template in
                        NavigationLink {
                            InstructorTemplateDetailView(authManager: _authManager, instructorUser: $instructorUser, template: template)
                        } label: {
                            Text("\(template.name)")
                        }
                    }
                }
                .listStyle(.grouped)
                
                
                NavigationLink(destination: InstructorNewTemplateView(authManager: _authManager,instructorUser: $instructorUser)) {
                    Text("Add new template")
                }
            }
        }
    }
}

#Preview {
    InstructorTemplateView(instructorUser: .constant( InstructorManager(isMocked: true)))
        .environment(AuthManager(isMocked: true, role: "instructor"))
}
