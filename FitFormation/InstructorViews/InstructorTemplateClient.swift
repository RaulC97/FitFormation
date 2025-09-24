//
//  InstructorTemplateClient.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/8/24.
//

import SwiftUI

struct InstructorTemplateClient: View {
    @Binding var instructorUser: InstructorManager
    var client: Client
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        VStack {
            Text("Add template to client")
                .padding()
                .foregroundStyle(.white)
                .bold()
                .font(.largeTitle)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(.orange)
        
        // List of all the templates the user has. After clicking on the template, will be added to clients' database and be able to be seen by client
        NavigationView {
            VStack {
                Text("Add Template for \(client.fullName)")
                    .font(.headline)
                    .padding()

                // List of templates
                List(instructorUser.templates, id: \.self) { template in
                    Button(action: {

                        instructorUser.addTemplateToClient(clientId: client.id, templateId: template.id)
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Text(template.name)
                    }
                }
                .listStyle(.grouped)
            }
        }
    }
}

#Preview {
    InstructorTemplateClient(instructorUser: .constant(InstructorManager(isMocked: true)), client: Client(id: "110", firstName: "John", lastName: "Fire", phoneNumber: "500", email: "test@gmail.com", workouts: []))
}
