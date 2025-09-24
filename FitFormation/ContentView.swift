//
//  ContentView.swift
//  FitFormation
//
//  Created by Raul Chavez on 11/19/24.
//

import SwiftUI

struct ContentView: View {
    
    @Environment(AuthManager.self) var authManager
    
    @State var email: String = ""
    @State var password: String = ""
    
    
    var body: some View {
        
        NavigationStack {
            
            VStack {
                Text("FitFormation")
                    .padding()
                    .foregroundStyle(.white)
                    .bold()
                    .font(.largeTitle)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 120)
            .background(.blue)
            
            
            Spacer()
            VStack {
                Image("Fit Formation")
                    .resizable()
                    .frame(width: 250,height: 250)
                
//                Text("FitFormation")
//                    .padding()
                Spacer()
                
                VStack {
                    
                    TextField("Email", text: $email)
                    SecureField("Password", text: $password)
                    
                }
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.never)
                
                Button("Login") {
                    authManager.signIn(email: email, password: password)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                
                
                HStack {
                    
                    NavigationLink(destination: InstructorSignUpView()) {
                        Text("Instructor Signup")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.orange)
                            .foregroundStyle(.white)
                            .cornerRadius(10)
                    }
                    .navigationTitle("FitFormation")
                    .navigationBarTitleDisplayMode(.inline)
                    .navigationBarHidden(true)
                    
                    
                    NavigationLink(destination: ClientSignupView()) {
                        Text("Client Signup")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.green)
                            .foregroundStyle(.white)
                            .cornerRadius(10)
                    }
                    .navigationTitle("FitFormation")
                    .navigationBarTitleDisplayMode(.inline)
                    .navigationBarHidden(true)
                    
                }
                Spacer()
            }
            .padding()
            
            Spacer()
        }
        
    }
}

#Preview {
    ContentView()
        .environment(AuthManager(role: "none"))
}
