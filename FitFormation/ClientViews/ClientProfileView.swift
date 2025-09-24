//
//  ClientProfileView.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/9/24.
//

import SwiftUI

struct ClientProfileView: View {
    
    @Environment(AuthManager.self) var authManager
    @Binding var clientUser: ClientManager
    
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
        .background(.green)
        
        // List out the clients details and their assigned instructor's detials
        Form {
            Section(header: Text("Details")) {
                HStack {
                    Text("Name: ")
                    Spacer()
                    Text("\(clientUser.fullName)")
                }
                HStack {
                    Text("Email: ")
                    Spacer()
                    Text("\(clientUser.email)")
                }
                HStack {
                    Text("Phone Number: ")
                    Spacer()
                    Text("\(clientUser.phoneNumber)")
                }
            }
            Section(header: Text("Instructor details")) {
                HStack {
                    Text("Name: ")
                    Spacer()
                    Text("\(clientUser.instructor.fullName)")
                }
                HStack {
                    Text("Email: ")
                    Spacer()
                    Text("\(clientUser.instructor.email)")
                }
                HStack {
                    Text("Phone Number: ")
                    Spacer()
                    Text("\(clientUser.instructor.phoneNumber)")
                }
                
            }
        }
        .frame(height: 400)
        
        // Sign out button that returns you to the login view.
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
    ClientProfileView(clientUser: .constant(ClientManager(isMocked: true)))
        .environment(AuthManager.init(isMocked: true,role:"client"))
}
