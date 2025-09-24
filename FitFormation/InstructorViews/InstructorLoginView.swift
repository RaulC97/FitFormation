//
//  InstructorLoginView.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/2/24.
//

import SwiftUI

struct InstructorLoginView: View {
    
    @Environment(AuthManager.self) var authManager
    @State var instructorUser: InstructorManager
    
    init(isMocked: Bool = false) {
        instructorUser = InstructorManager(isMocked: isMocked)
    }
    
    var body: some View {
        
        // Creates three tabs, Clients, profile and templates
        
        TabView {
            
            // Clients tab lists out all the clients. Clicking on
            // a  client leads you to more details about that client
            // and instructor user is able to assign more workout templates
            // to said client
            NavigationStack {
                VStack {
                    Text("Client list")
                        .padding()
                        .foregroundStyle(.white)
                        .bold()
                        .font(.largeTitle)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 80)
                .background(.orange)
                VStack {
                    Text("Welcome \(instructorUser.fullName)")
                        .font(.title2)
                }
                VStack {
                    List {
                        // will list out all instructor's clients. if not will display a message
                        
                        if instructorUser.clients.isEmpty {
                            Text("You have not clinets yet.")
                        } else {
                            ForEach(instructorUser.clients, id: \.id) { client in
                                NavigationLink {
                                    InstructorClientDetailView(authManager: _authManager, client: client, instructorUser: $instructorUser)
                                } label: {
                                    Text("\(client.firstName) \(client.lastName)")
                                        .font(.headline)
                                }
                            }
                        }
                    }
                    .listStyle(.grouped)
                    
                    
                    VStack {
                        Text("")

                    }
                    
                }
                .navigationTitle("Instructor login")
                .onAppear {
                    if let userId = authManager.user?.uid {
                        //instructorUser.getInstructorUser(Id: userId)
                        instructorUser.startListeningForUpdates(id: userId)
                    } else {
                        print("User is not logged in or user ID is nil.")
                    }
                }
                
            }
            .tabItem {
                Label("Clients", systemImage: "person.3")
            }
            
            // Profile Tab, will display information about the instructor and
            // clients information
            NavigationStack {

                InstructorProfileView(authManager: _authManager,instructorUser: $instructorUser)
                    .navigationTitle("Profile")
            }
            .tabItem {
                Label("Profile", systemImage: "person")
            }
            
            // Templates tab. Will display all the templates instructor has, able to review templates, and able create templates.
            NavigationStack {
                InstructorTemplateView(instructorUser: $instructorUser)
                    .navigationTitle("Template")
            }
            .tabItem {
                Label("Templates", systemImage: "doc.text")
            }
        }
        .tint(.orange)
    }
}

#Preview {
    InstructorLoginView(isMocked: true)
        .environment(AuthManager(isMocked: true, role: "instructor"))
}
