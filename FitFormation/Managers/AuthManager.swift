//
//  AuthManager.swift
//  FitFormation
//
//  Created by Raul Chavez on 11/30/24.
//

import SwiftUI
import FirebaseAuth
import FirebaseFirestore

@Observable
class AuthManager{
    
    var user: User?
    var role: String?
    
    // test
    var isMocked: Bool = false
    
    var userId: String? {
        isMocked ? "101test" : user?.uid
    }
    
    init(isMocked: Bool = false, role: String = "nil") {
        self.isMocked = isMocked
        self.role = role
    }
    
    func signUpInstructor(instructor: InstructorUser) {
        var instructor = instructor
        Task {
            do {
                let authResult = try await Auth.auth().createUser(withEmail: instructor.email, password: instructor.password)
                user = authResult.user
                instructor.id = user!.uid
                role = "instructor"
                
                let database = Firestore.firestore()
                let instructorData : [String: Any] = [
                    "id": instructor.id,
                    "email": instructor.email,
                    "firstName": instructor.firstName,
                    "lastName": instructor.lastName,
                    "fullName": instructor.fullName,
                    "phoneNumber": instructor.phoneNumber,
                    "clients": [],
                    "template": []
                ]
                try await database.collection("instructors").document(user!.uid).setData(instructorData)

            } catch {
                print(error)
            }
            
        }
        

    }
    
    func signUpClient(client: ClientUser) {
        var client = client
        Task {
            do {
                let authResult = try await Auth.auth().createUser(withEmail: client.email, password: client.password)
                user = authResult.user
                role = "client"
                client.id = user!.uid
                
                let database = Firestore.firestore()
                let clientData: [String: Any] = [
                    "id": client.id,
                    "email": client.email,
                    "firstName": client.firstName,
                    "lastName": client.lastName,
                    "fullName": client.fullName,
                    "phoneNumber": client.phoneNumber,
                    "instructorId": client.instructorId,
                    "instructorFullName": client.instructorFullName,
                    "workouts": []
                ]
                try await database.collection("clients").document(user!.uid).setData(clientData)
                
                // Update the instructor with the new client
                let instructorRef = database.collection("instructors").document(client.instructorId)
                try await instructorRef.updateData([
                    "clients": FieldValue.arrayUnion([client.id]) // Add the new client ID to the instructor's clients array
                ])
                
            } catch {
                print(error)
            }
        }
    }
    
    func signIn(email: String, password: String) {
        Task {
            do {
                let authResult = try await Auth.auth().signIn(withEmail: email, password: password)
                user = authResult.user
                
                // Fetch user role from Firestore
                let database = Firestore.firestore()
                let userDoc = try await database.collection("instructors").document(user!.uid).getDocument()
                if userDoc.exists {
                    role = "instructor"
                } else {
                    // Check if the user is a client
                    let clientDoc = try await database.collection("clients").document(user!.uid).getDocument()
                    if clientDoc.exists {
                        role = "client"
                    } else {
                        role = nil // User not found in either collection
                    }
                }
                
            } catch {
                print(error)
            }
        }
    }
    
    func signOut() {
        do {
            try Auth.auth().signOut()
            user = nil
        } catch {
            print(error)
        }
    }
    
    func fetchInstructors() async throws -> [(id: String, fullName: String)] {
        let database = Firestore.firestore()
        let snapshot = try await database.collection("instructors").getDocuments()
        
        var instructors: [(id: String, fullName: String)] = []
        
        for document in snapshot.documents {
            if let fullName = document.data()["fullName"] as? String {
                let id = document.documentID
                instructors.append((id: id, fullName: fullName))
            }
        }
        
        return instructors
    }
}

