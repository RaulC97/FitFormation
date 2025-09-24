//
//  ClientSignupView.swift
//  FitFormation
//
//  Created by Raul Chavez on 11/28/24.
//

import SwiftUI

struct ClientSignupView: View {
    @Environment(AuthManager.self) var authManager
    
    @State var email: String = ""
    @State var firstName: String = ""
    @State var lastName: String = ""
    @State var password: String = ""
    @State var phoneNumber: String = ""
    @State private var selectedInstructor: String = ""
    @State private var instructors: [(id: String, fullName: String)] = []
    
    
    var body: some View {
        
        // Sets up client information
        VStack {
            Text("Client Sign Up")
                .bold()
                .font(.largeTitle)
                .frame(maxWidth:.infinity)
                .frame(height:80)
                .background(.green)
                .foregroundStyle(.white)
            
            VStack(spacing:1) {
                HStack {
                    Text("Email:")
                    TextField("Email", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                }
                .padding()
                
                HStack {
                    Text("First name:")
                    TextField("first name", text: $firstName)
                        .textFieldStyle(.roundedBorder)
                }
                .padding()
                
                HStack {
                    Text("Last name:")
                    TextField("Last name", text:$lastName)
                        .textFieldStyle(.roundedBorder)
                }
                .padding()
                
                HStack {
                    Text("Password")
                    SecureField("password", text:$password)
                        .textFieldStyle(.roundedBorder)
                }
                .padding()
                
                HStack {
                    Text("Phone Number:")
                    TextField("phone number", text: $phoneNumber)
                        .textFieldStyle(.roundedBorder)
                }
                .padding()
                
                HStack {
                    Text("Instructor:")
                    Picker("Selecte Instructor", selection: $selectedInstructor) {
                        Text("Select an instructor").tag("")
                        ForEach(instructors, id: \.id) { instructor in
                            Text(instructor.fullName).tag(instructor.id)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    .onChange(of: selectedInstructor) { _, newValue in
                        if let selectedInstructor = instructors.first(where: {$0.id == newValue}) {
                            print("Selected Instructor: \(selectedInstructor.fullName) \(selectedInstructor.id)")
                        }
                    }
                    Spacer()
                }
                .padding()
                
            }
            .padding(.bottom,20)
            
            Button("Sign Up") {
                let selectedInstructorFullName = instructors.first(where: {
                    $0.id == selectedInstructor })?.fullName ?? "Unknown instructor"
                
                let newUser = ClientUser(
                    id: UUID().uuidString,
                    email: email,
                    password: password,
                    firstName: firstName,
                    lastName: lastName,
                    instructorId: selectedInstructor,
                    instructorFullName: selectedInstructorFullName,
                    phoneNumber: phoneNumber
                )
                
                print("\(newUser)")
                authManager.signUpClient(client: newUser)
                
            }
            .padding()
            .frame(width: 350)
            .background(.green)
            .cornerRadius(30)
            .foregroundStyle(.white)
            .bold()
            
            Spacer()
        }
        .onAppear {
            Task {
                do {
                    instructors = try await authManager.fetchInstructors()
                } catch {
                    print("Error fetching instructors: \(error)")
                }
            }
        }
        
    }
}


#Preview {
    ClientSignupView()
        .environment(AuthManager(role: "none"))
}
