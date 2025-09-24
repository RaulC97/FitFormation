//
//  InstructorNewTemplateView.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/4/24.
//

import SwiftUI

struct InstructorNewTemplateView: View {
    @Environment(AuthManager.self) var authManager
    //let exercises: [Exercise]
    @Binding var instructorUser: InstructorManager
    
    let muscleGroup = ["---","abdominals","abductors","adductors",
                       "biceps","calves","chest","forearms","glutes",
                       "hamstrings","lats","lower_back","middle_back",
                       "neck,quadriceps","traps","triceps"]
    
    let difficulties = ["---","Any", "beginner", "intermediate", "expert"]
    
    @State private var selectedExercise = "Incline Hammer Curls"
    
    @State private var selectedMuscleGroup = "---"
    @State private var selectedDifficulty = "---"
    
    @State private var reps: Int = 8
    @State private var sets: Int = 2
    
    @State private var templateDesription: String = ""
    @State private var templateName: String = ""
    
    @State private var selectedExercises: [ExerciseGet] = []
    
    @State private var listOfExercise: [Exercise] = []
    @State private var selectedExerciseInstruction: String = ""
    
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack {
            Text("New Template details")
                .padding()
                .foregroundStyle(.white)
                .bold()
                .font(.largeTitle)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(.orange)
        
        // Displays the added exercises for this template
        VStack {
            Text("Added Exercises:")
            ForEach(selectedExercises, id: \.name) { exercise in
                Text("\(exercise.name) - Sets: \(exercise.sets), Reps: \(exercise.rep)")
            }
        }
        .padding()
        
        // Allows user to add a name to template
        HStack {
            Text("Template Name: ")
            TextField("Enter name of the template", text: $templateName)
                .textFieldStyle(.roundedBorder)
        }
        .padding()
        
        // Add a description for the template
        HStack {
            Text("Description: ")
            TextField("Enter template description", text: $templateDesription)
                .textFieldStyle(.roundedBorder)
        }
        .padding()
        
        // Get a list of exercises but calling the API ninjas.
        // These first two pickers set up the parameters for the call
        HStack(spacing:2) {

            Picker("Select muscle Group: ", selection: $selectedMuscleGroup) {
                ForEach(muscleGroup,id: \.self) { muscle in
                    Text(muscle)
                }
            }
            .pickerStyle(MenuPickerStyle())
            
            Picker("Select difficulty: ", selection: $selectedDifficulty) {
                ForEach(difficulties, id: \.self) { difficulty in
                    Text(difficulty)
                }
            }
            .disabled(selectedMuscleGroup == "---")
            .onChange(of: selectedDifficulty) {_,_ in
                Task {
                    await fetchExercises()
                }
            }
            
            Picker("Select exercise: ", selection: $selectedExercise) {
                ForEach(listOfExercise, id: \.self.name) { exercise in
                    Text(exercise.name)
                }
            }
            .onChange(of: selectedExercise) { _, newValue in
                if let selected = listOfExercise.first(where: { $0.name == newValue}) {
                    selectedExerciseInstruction = selected.instructions
                }
            }
        }

        
        // user is able to input the number of reps and sets.
        VStack(spacing:20) {
            
            HStack {
                Text("Enter Reps: ")
                    .font(.headline)
                TextField("Reps", value: $reps, formatter: NumberFormatter())
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.center)
                    .frame(width: 50)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .onChange(of: reps) { _, newValue in
                        if newValue > 30 {
                            reps = 30
                        }
                    }
                Stepper(value:$reps, in: 1...30, step:1) {
                    Text("Adjust reps")
                        .font(.headline)
                }
            }
            
        }
        .padding()
        
        VStack(spacing: 20) {
            
            HStack {
                Text("enter Sets: ")
                TextField("Sets", value: $sets, formatter: NumberFormatter())
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.center)
                    .frame(width:50)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .onChange(of: sets) { _, newValue in
                        if newValue > 6 {
                            sets = 6
                        }
                    }
                Stepper(value: $sets, in: 1...6, step:1) {
                    Text("Adjust sets")
                        .font(.headline)
                }
            }
        }
        .padding()
        
        // User is able to add the exercise with the current reps and sets to a list

        Button("Add Exercise") {
            print(selectedExercise,selectedExercise,selectedExerciseInstruction,sets,reps)
            let newExercise = ExerciseGet(name: selectedExercise, muscle: selectedMuscleGroup, instruction: selectedExerciseInstruction, sets: sets, rep: reps)
            selectedExercises.append(newExercise)
            
            selectedExercise = "Incline Hammer Curls"
            selectedMuscleGroup = "---"
            selectedDifficulty = "---"
            reps = 8
            sets = 2
        }
        .frame(width: 200, height: 50)
        .background(Color.orange)
        .cornerRadius(20)
        .foregroundStyle(.white)
        .padding()
        

        // User is able to save the template to the database
        Button("Create template") {
            if let userID = authManager.user?.uid {
                let newTemplate = Template(id: "", name: templateName, desc: templateDesription, createdBy: userID, exercises: selectedExercises)
                instructorUser.addTemplate(templates: newTemplate)
                presentationMode.wrappedValue.dismiss()
            } else {
                print("User is not logged in or user id is nil")
            }
        }
        .frame(width: 200, height: 50)
        .background(Color.blue)
        .cornerRadius(20)
        .foregroundStyle(.white)
        

        Spacer()
    }
    
    // Function to get a list of exercise from API ninjas
    private func fetchExercises() async {
        // Construct the URL with query parameters
        var urlComponents = URLComponents(string: "https://api.api-ninjas.com/v1/exercises")!
        
        // Initialize the query items array
        var queryItems: [URLQueryItem] = []
        
        // Only add the muscle group if it's not "any"
        if selectedMuscleGroup != "any" {
            queryItems.append(URLQueryItem(name: "muscle", value: selectedMuscleGroup))
        }
        
        // Only add the difficulty if it's not "Any"
        if selectedDifficulty != "Any" {
            queryItems.append(URLQueryItem(name: "difficulty", value: selectedDifficulty))
        }
        
        // Assign the query items to the URL components
        urlComponents.queryItems = queryItems
        
        let url = urlComponents.url!
        
        var request = URLRequest(url: url)
        request.setValue("SHx2pCqfHrCzEwjXWEHPLg==pUvsbefwRWF8jJae", forHTTPHeaderField: "X-Api-Key") // Add your API key here
        
        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            
            // Print the raw data for debugging
            if let jsonString = String(data: data, encoding: .utf8) {
                print("Raw JSON Response: \(jsonString)")
            }
            
            // Decode the response directly to an array of Exercise
            let exercises = try JSONDecoder().decode([Exercise].self, from: data)
            
            // Check if the response data is empty
            if exercises.isEmpty {
                print("No exercises found for the selected muscle group and difficulty.")
                self.listOfExercise = [] // Set to empty array
                self.selectedExercise = "" // Reset selectedExercise if no exercises found
            } else {
                self.listOfExercise = exercises
                self.selectedExercise = exercises.first?.name ?? "" // Set to the first exercise's name
            }
        } catch {
            print("Error decoding JSON: \(error.localizedDescription)")
        }
    }
}



#Preview {
    InstructorNewTemplateView(instructorUser: .constant(InstructorManager(isMocked: true)))
        .environment(AuthManager(isMocked: true, role: "instructor"))
}
