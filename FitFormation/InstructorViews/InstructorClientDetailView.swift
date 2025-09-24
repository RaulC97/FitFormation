//
//  InstructorClientDetailView.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/3/24.
//

import SwiftUI

struct InstructorClientDetailView: View {
    @Environment(AuthManager.self) var authManager
    
    @State var client: Client
    @Binding var instructorUser : InstructorManager

    var body: some View {
        VStack {
            Text("Client Detail")
                .padding()
                .foregroundStyle(.white)
                .bold()
                .font(.largeTitle)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(.orange)
        NavigationView {

            let index = instructorUser.clients.firstIndex(where: { $0.id == client.id })
            
            VStack(alignment: .leading, spacing: 10) {
                
                Text("Client Details")
                    .font(.headline)
                    .padding(.bottom, 5)
                
                Text(client.fullName)
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("Phone: \(client.phoneNumber)")
                    .font(.subheadline)
                
                Text("Email: \(client.email)")
                    .font(.subheadline)
                    .foregroundColor(.blue)
                Text("Instructor name: \(instructorUser.fullName)")
                
                Text("Client ID: \(client.id)")
                
                Text("Client's workouts:")
                ForEach(client.workouts, id: \.id) { workout in
                    Text(workout.name)
                }
                
                Text("Client workout: \(instructorUser.clients[index!].workouts)")
                
                NavigationLink(destination: InstructorTemplateClient(instructorUser: $instructorUser, client: client)) {
                    Text("Go to Instructor Template Client")
                        .buttonStyle(.borderedProminent)
                }
                .padding()
            }
            .padding()
            .onAppear {
                if let userId = authManager.user?.uid {
                    instructorUser.startListeningForUpdates(id: userId)
                }
                print(instructorUser.clients[index!].workouts)
            }
        }
    }
}

#Preview {
    InstructorClientDetailView(client: Client(id: "110", firstName: "John", lastName: "Fire", phoneNumber: "500", email: "test@gmail.com", workouts: [Template(id: "123",name: "Template Abs", desc: "template about abs", createdBy: "MEE ", exercises: [ ExerciseGet(name: "Ab crunch", muscle: "Abs", instruction: "Just do it dummy", sets: 3, rep: 12), ExerciseGet(name: "Lower abs", muscle: "abs", instruction: "Legs now", sets: 3, rep: 12)])]), instructorUser: .constant(InstructorManager(isMocked: true)))
        .environment(AuthManager(isMocked: true, role: "instructor"))
}

