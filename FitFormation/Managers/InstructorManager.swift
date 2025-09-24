//
//  InstructorManager.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/2/24.
//

import SwiftUI
import FirebaseFirestore

@Observable
class InstructorManager {
    var firstName: String = ""
    var lastName: String = ""
    var email: String = ""
    var fullName: String {
        return "\(firstName) \(lastName)"
    }
    var phoneNumber: String = ""
    var clients: [Client] = []
    var templates: [Template] = []
    
    private let dataBase = Firestore.firestore()
    
    
    init(isMocked: Bool = false) {
        if isMocked {
            firstName = "Test"
            lastName = "Money"
            email = "testMoney@gmail.com"
            phoneNumber = "561"
            clients = [
                Client(id: "clientIdTest", firstName: "Rafael", lastName: "Villar", phoneNumber: "000", email: "client1@gmail.com", workouts: []),
                Client(id: "cleint2IdTest", firstName: "Josh", lastName: "Man", phoneNumber: "999", email: "client2@gmail.com", workouts: [])
            ]
            templates = [
                Template(id: "123",name: "Template Abs", desc: "template about abs", createdBy: "MEE ", exercises: [ ExerciseGet(name: "Ab crunch", muscle: "Abs", instruction: "Just do it dummy", sets: 3, rep: 12), ExerciseGet(name: "Lower abs", muscle: "abs", instruction: "Legs now", sets: 3, rep: 12)]),
                Template(id: "345",name: "Template arms", desc: "template about arms", createdBy: "MEE ", exercises: [ExerciseGet(name: "Bicep Curl", muscle: "Bicep", instruction: "hammer time", sets: 3, rep: 12), ExerciseGet(name: "Tricep pull down", muscle: "Triceps", instruction: "BeepBoo", sets: 3, rep: 12)])
            ]
        } else {
        }
    }
    
    func startListeningForUpdates(id: String) {
        
        let docRef = dataBase.collection("instructors").document(id)
        docRef.addSnapshotListener { (document, error) in
            if let error = error {
                print("\(error)")
                return
            }
            
            if let document = document, document.exists {
                let data = document.data()
                self.firstName = data?["firstName"] as? String ?? ""
                self.lastName = data?["lastName"] as? String ?? ""
                self.email = data?["email"] as? String ?? ""
                self.phoneNumber = data?["phoneNumber"] as? String ?? ""
                
                // Start listening for client updates

                self.startListeningForTemplateUpdates(instructorId: id)
                self.startListeningForClientUpdates(instructorId: id)

            }
        }
    }

    // New method to start listening for client updates
    private func startListeningForClientUpdates(instructorId: String) {
        dataBase.collection("clients").whereField("instructorId", isEqualTo: instructorId).addSnapshotListener { (snapshot, error) in
            if let error = error {
                print("Error listening for client updates: \(error)")
                return
            }
            
            self.clients = snapshot?.documents.compactMap { doc -> Client? in
                let data = doc.data()
//                let workoutIds = data["workout"] as? [String] ?? []
                return Client(
                    id: doc.documentID,
                    firstName: data["firstName"] as? String ?? "",
                    lastName: data["lastName"] as? String ?? "",
                    phoneNumber: data["phoneNumber"] as? String ?? "",
                    email: data["email"] as? String ?? "",
                    workouts: []
                )
            } ?? []
            
            self.updateClientsWithTemplates()
        }
    }
    
    private func updateClientsWithTemplates() {
        for client in clients {
            let workoutIds = client.workouts.map { $0.id }
            startListeningForWorkoutUpdates(workoutIds: workoutIds, for: client)
        }
    }
    
    private func startListeningForWorkoutUpdates(workoutIds: [String], for client: Client) {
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
                    
                    // Update the client's workouts
                    if let index = self.clients.firstIndex(where: { $0.id == client.id }) {
                        if let workoutIndex = self.clients[index].workouts.firstIndex(where: { $0.id == template.id }) {
                            self.clients[index].workouts[workoutIndex] = template // Update existing workout
                        } else {
                            self.clients[index].workouts.append(template) // Add new workout
                        }
                    }
                }
            }
        }
    }
    
    private func startListeningForTemplateUpdates(instructorId: String) {
        dataBase.collection("templates").whereField("createdby", isEqualTo: instructorId).addSnapshotListener { (snapshot, error) in
            if let error = error {
                print("Error listening for template updates: \(error)")
                return
            }
            
            self.templates = snapshot?.documents.compactMap { doc -> Template? in
                let data = doc.data()
                let exercisesData = data["exercise"] as? [[String: Any]] ?? []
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
                return Template(
                    id: data["id"] as? String ?? "",
                    name: data["name"] as? String ?? "",
                    desc: data["description"] as? String ?? "",
                    createdBy: data["createdby"] as? String ?? "",
                    exercises: exercises
                )
            } ?? []
        }
    }
    

    
    func addTemplate(templates: Template) {
        
        let id = UUID().uuidString
        
        let exercisesData: [[String: Any]] = templates.exercises.map { exercise in
            return [
                "name": exercise.name,
                "muscle": exercise.muscle,
                "instruction": exercise.instruction,
                "sets": exercise.sets,
                "rep": exercise.rep
            ]
        }
        
        let templateData: [String: Any] = [
            "id": id,
            "name": templates.name,
            "description": templates.desc,
            "exercise": exercisesData,
            "createdby": templates.createdBy
        ]
        dataBase.collection("templates").document(id).setData(templateData) { error in
            if let error = error {
                print("Error adding template: \(error)")
            } else {
                print("Template succesfully added with ID: \(id)")
            }
        }
        
        let instructorRef = dataBase.collection("instructors").document(templates.createdBy)
        instructorRef.updateData(["template": FieldValue.arrayUnion([id])])
    }
    
    func updateTemplate(templateId: String, exercise: ExerciseGet) {
        let templateRef = dataBase.collection("templates").document(templateId)
        
        templateRef.getDocument { (document, error) in
            if let error = error {
                print("Error fetching template: \(error)")
                return
            }
            
            guard let document = document, document.exists,
                  var data = document.data(),
                  var exercisesData = data["exercise"] as? [[String: Any]] else {
                print("Template does not exist or has no exercises.")
                return
            }
            
            // Find the exercise to update
            for index in 0..<exercisesData.count {
                if exercisesData[index]["name"] as? String == exercise.name {
                    exercisesData[index]["sets"] = exercise.sets
                    exercisesData[index]["rep"] = exercise.rep
                    break
                }
            }
            
            // Update the template with the modified exercises
            data["exercise"] = exercisesData
            templateRef.setData(data) { error in
                if let error = error {
                    print("Error updating template: \(error)")
                } else {
                    print("Template successfully updated")
                }
            }
        }
    }
    

    
    func addTemplateToClient(clientId: String, templateId: String) {
        let clientRef = dataBase.collection("clients").document(clientId)
        
        // Fetch the template from the local templates array
        guard let templateToAdd = templates.first(where: { $0.id == templateId }) else {
            print("Template with ID \(templateId) not found.")
            return
        }
        
        // Update the client's workouts with the selected template
        clientRef.updateData(["workouts": FieldValue.arrayUnion([templateId])]) { error in
            if let error = error {
                print("Error adding template to client: \(error)")
            } else {
                print("Successfully added template with ID \(templateId) to client \(clientId).")
                
                // Update the local clients array
                if let index = self.clients.firstIndex(where: { $0.id == clientId }) {
                    self.clients[index].workouts.append(templateToAdd) // Append the actual Template object
                }
            }
        }
    }
    
}
