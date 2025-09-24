//
//  ClientLoginView.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/2/24.
//

import SwiftUI

struct ClientLoginView: View {
    
    @Environment(AuthManager.self) var authManager
    @State var clientUser: ClientManager
    
    init(isMocked: Bool = false) {
        clientUser = ClientManager(isMocked: isMocked)
    }
    
    
    
    var body: some View {
        
        // Creates two tabs, workouts and profile
        TabView {
            
            // If the Workouts tab is pressed, this will appear
            NavigationStack {
                VStack{
                    Text("Workout list")
                        .padding()
                        .foregroundStyle(.white)
                        .bold()
                        .font(.largeTitle)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 80)
                .background(.green)
                
                //Displays the client's name ansd instructor's name
                VStack {
                    Text("Welcome \(clientUser.fullName)")
                    
                    Divider()
                    Text("Instructor name: \(clientUser.instructor.fullName)")
                }
                VStack {
                    // Displays all the assigned workouts this client has. If there is none , will inform the user
                    // Clicking on the workout will lead you to workout details
                    List {
                        if clientUser.workout.isEmpty {
                            Text("No assigned workout yet. Wait for instructor to assign workouts")
                        } else {
                            ForEach(clientUser.workout, id: \.id) { workout in
                                NavigationLink {
                                    ClientWorkoutDetailView(authManager: _authManager, workout: workout)
                                    
                                } label: {
                                    Text("\(workout.name)")
                                        .font(.headline)
                                }
                            }
                        }
                            
                    }
                    .listStyle(.grouped)
                }
                .navigationTitle("Workouts")
                
                // Sets up the clients information and listens for changes in the datase, such as added workouts
                .onAppear {
                    if let userId = authManager.user?.uid {
                        clientUser.startListeningForClientUpdates(clientId: userId)
                    } else {
                        print("User is not logged in or user id is nil")
                    }
                }

            }
            .tabItem {
                Label("Workouts", systemImage: "doc.on.doc")
            }
            
            // This  leads you to more about clients details, such as name, email, phone number, and details about instructor
            NavigationStack {

                ClientProfileView(authManager: _authManager, clientUser: $clientUser)
            }
            .tabItem {
                Label("Profile", systemImage: "person")
            }
            

        }
        .tint(.green)
        
    }
}

#Preview {
    ClientLoginView(isMocked: true)
        .environment(AuthManager(isMocked: true, role: "client"))
}
