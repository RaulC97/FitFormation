//
//  InstructorProfileView.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/4/24.
//

import SwiftUI

struct InstructorProfileView: View {
    
    @Environment(AuthManager.self) var authManager
    @Binding var instructorUser: InstructorManager

    
    var body: some View {
        
        VStack {
            Text("Profile")
                .padding()
                .foregroundStyle(.white)
                .bold()
                .font(.largeTitle)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(.orange)
        
        //Displays infromation about the instructor user, and all their clients
        Form {
            Section(header: Text("Detials")) {
                HStack {
                    Text("Name: ")
                    Spacer()
                    Text("\(instructorUser.fullName)")
                }
                HStack {
                    Text("Email: ")
                    Spacer()
                    Text("\(instructorUser.email)")
                }
                HStack {
                    Text("Phone Number: ")
                    Spacer()
                    Text("\(instructorUser.phoneNumber)")
                }
            }
            
            Section(header: Text("Client details")) {
                ForEach(instructorUser.clients, id: \.self) { client in
                    VStack {
                        HStack {
                            Text("Name: ")
                            Spacer()
                            Text("\(client.fullName)")
                        }
                        HStack {
                            Text("Email: ")
                            Spacer()
                            Text("\(client.email)")
                        }
                        HStack {
                            Text("Phone Number: ")
                            Spacer()
                            Text("\(client.phoneNumber)")
                        }
                    }
                }
            }
        }
        .frame(height: 600)
        
        // Add a button to sign out and return to login view
        Button("Sign Out") {
            
            authManager.signOut()
            
        }
        .frame(width: 200, height: 50)
        .background(Color.red)
        .cornerRadius(20)
        .foregroundStyle(.white)
        Spacer()
    }
}

#Preview {
    InstructorProfileView(instructorUser: .constant(InstructorManager(isMocked: true)))
        .environment(AuthManager.init(isMocked: true, role: "instructor"))
    
}
