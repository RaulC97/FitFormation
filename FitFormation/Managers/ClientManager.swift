//
//  ClientManager.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/2/24.
//

import SwiftUI
import FirebaseFirestore

@Observable
class ClientManager {
    
    var firstName: String = ""
    var lastName: String = ""
    var email: String = ""
    var fullName: String {
        return "\(firstName) \(lastName)"
    }
    var phoneNumber: String = ""
    var instructor: Instructor = Instructor(
        id: "",
        firstName: "",
        lastName: "",
        phoneNumber: "",
        email: ""
    )
    var workout: [Template] = []
    
    private let dataBase = Firestore.firestore()
    
    init(isMocked: Bool = false) {
        if isMocked {
            firstName = "Josh"
            lastName = "Man"
            email = "client@gmail.com"
            phoneNumber = "999"
            instructor = Instructor(
                id : "insturctorIdtest",
                firstName: "Money",
                lastName: "Chavez",
                phoneNumber: "561",
                email: "instructor@gmail.com"
            )
            workout = [
                Template(id: "123",name: "Template Abs", desc: "template about abs", createdBy: "MEE ", exercises: [ ExerciseGet(name: "Ab crunch", muscle: "Abs", instruction: "Just do it dummy", sets: 3, rep: 12), ExerciseGet(name: "Lower abs", muscle: "abs", instruction: "Legs now", sets: 3, rep: 12)]),
                Template(id: "345",name: "Template arms", desc: "template about arms", createdBy: "MEE ", exercises: [ExerciseGet(name: "Bicep Curl", muscle: "Bicep", instruction: "hammer time", sets: 3, rep: 12), ExerciseGet(name: "Tricep pull down", muscle: "Triceps", instruction: "BeepBoo", sets: 3, rep: 12)])
            ]
        } else {
            
        }
        
    }
    func getClientUser(Id: String) async {
        
        let docRef = dataBase.collection("clients").document(Id)
        
        do {
            let document = try await docRef.getDocument()
            if document.exists {
                let data = document.data()
                self.firstName = data?["firstName"] as? String ?? ""
                self.lastName = data?["lastName"] as? String ?? ""
                self.email = data?["email"] as? String ?? ""
                self.phoneNumber = data?["phoneNumber"] as? String ?? ""
                if let instructorId = data?["instructorId"] as? String {
                    self.fetchInstructor(instructorId: instructorId)
                }
                
                
            }
        } catch {
            print("Error: \(error)")
        }
        
        
    }
    
    private func fetchInstructor(instructorId: String) {
        
        dataBase.collection("instructors").document(instructorId).getDocument { (document, error) in
            if let document = document, document.exists {
                let data = document.data()
                self.instructor = Instructor(
                    id: document.documentID,
                    firstName: data?["firstName"] as? String ?? "",
                    lastName: data?["lastName"] as? String ?? "",
                    phoneNumber: data?["phoneNumber"] as? String ?? "",
                    email: data?["email"] as? String ?? ""
                )
            }
        }
    }
    
    func startListeningForClientUpdates(clientId: String) {
        let docRef = dataBase.collection("clients").document(clientId)
        docRef.addSnapshotListener { (document, error) in
            if let error = error {
                print("Error listening for client updates: \(error)")
                return
            }
            
            if let document = document, document.exists {
                let data = document.data()
                self.firstName = data?["firstName"] as? String ?? ""
                self.lastName = data?["lastName"] as? String ?? ""
                self.email = data?["email"] as? String ?? ""
                self.phoneNumber = data?["phoneNumber"] as? String ?? ""
                
                // Start listening for instructor updates
                if let instructorId = data?["instructorId"] as? String {
                    self.startListeningForInstructorUpdates(instructorId: instructorId)
                }
                
                // Start listening for workouts associated with this client
                if let workoutIds = data?["workouts"] as? [String] {
                    self.startListeningForWorkoutUpdates(workoutIds: workoutIds)
                }
            }
        }
    }

    private func startListeningForInstructorUpdates(instructorId: String) {
        let instructorRef = dataBase.collection("instructors").document(instructorId)
        instructorRef.addSnapshotListener { (document, error) in
            if let error = error {
                print("Error listening for instructor updates: \(error)")
                return
            }
            
            if let document = document, document.exists {
                let data = document.data()
                self.instructor = Instructor(
                    id: document.documentID,
                    firstName: data?["firstName"] as? String ?? "",
                    lastName: data?["lastName"] as? String ?? "",
                    phoneNumber: data?["phoneNumber"] as? String ?? "",
                    email: data?["email"] as? String ?? ""
                )
            }
        }
    }

    private func startListeningForWorkoutUpdates(workoutIds: [String]) {
        for id in workoutIds {
            let workoutRef = dataBase.collection("templates").document(id)
            workoutRef.addSnapshotListener { (document, error) in
                if let error = error {
                    print("Error listening for workout updates: \(error)")
                    return
                }
                
                if let document = document, document.exists {
                    let data = document.data()
                    let exercisesData = data?["exercise"] as? [[String: Any]] ?? []
                    let exercises = exercisesData.compactMap { exerciseDict -> ExerciseGet? in
                        guard let name = exerciseDict["name"] as? String,
                              let muscle = exerciseDict["muscle"] as? String,
                              let instruction = exerciseDict["instruction"] as? String,
                              let sets = exerciseDict["sets"] as? Int,
                              let rep = exerciseDict["rep"] as? Int else {
                            return nil
                        }
                        return ExerciseGet(name: name, muscle: muscle, instruction: instruction, sets: sets, rep: rep)
                    }
                    
                    let template = Template(
                        id: data?["id"] as? String ?? "",
                        name: data?["name"] as? String ?? "",
                        desc: data?["description"] as? String ?? "",
                        createdBy: data?["createdby"] as? String ?? "",
                        exercises: exercises
                    )
                    
                    // Update the workouts property (assuming you have a property for workouts)
                    if let index = self.workout.firstIndex(where: { $0.id == template.id }) {
                        self.workout[index] = template // Update existing workout
                    } else {
                        self.workout.append(template) // Add new workout
                    }
                }
            }
        }
    }
    
}

