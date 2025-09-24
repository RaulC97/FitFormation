//
//  InstructorSignUp.swift
//  FitFormation
//
//  Created by Raul Chavez on 11/28/24.
//

import SwiftUI

struct InstructorSignUpView: View {
    
    @Environment(AuthManager.self) var authManager

    
    @State var email: String = ""
    @State var firstName: String = ""
    @State var lastName: String = ""
    @State var password: String = ""
    @State var phoneNumber: String = ""
    
    
    var body: some View {
        
        // Sets up instructor user infromation
        VStack {
            
            VStack {
                Text("Instructor Sign Up")
                    .padding()
                    .foregroundStyle(.white)
                    .bold()
                    .font(.largeTitle)
                    .frame(maxWidth: .infinity)
                    .frame(height: 80)
                    .background(.orange)
            }
            .padding(.bottom,20)
            
            VStack(spacing:1) {
                HStack {
                    Text("Email")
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
                    TextField("last name", text: $lastName)
                        .textFieldStyle(.roundedBorder)
                }
                .padding()
                
                HStack {
                    Text("Password:")
                    SecureField("password", text: $password)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                }
                .padding()
                
                HStack {
                    Text("Phone Number:")
                    TextField("Phone Number", text: $phoneNumber)
                        .textFieldStyle(.roundedBorder)
                }
                .padding()
            }
            .padding(.bottom,20)
            
            Button("Sign Up") {
                
                let newUser = InstructorUser(
                    email: email,
                    password: password,
                    firstName: firstName,
                    lastName: lastName,
                    phoneNumber: phoneNumber
                )
                print("\(newUser)")
                authManager.signUpInstructor(instructor: newUser)
                
                
            }
            .padding()
            .frame(width: 350)
            .background(Color.orange)
            .cornerRadius(30)
            .foregroundStyle(.white)
            .bold()
            
            
            Spacer()
            
        }
        
    }
}

#Preview {
    InstructorSignUpView()
        .environment(AuthManager(role: "none"))
}
