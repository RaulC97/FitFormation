//
//  ClientWorkoutDetailView.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/8/24.
//

import SwiftUI

struct ClientWorkoutDetailView: View {
    @Environment(AuthManager.self) var authManager
    @State var workout: Template
    
    
    var body: some View {
        
        // Tells user the current view
        VStack{
            Text("Workout Details")
                .padding()
                .foregroundStyle(.white)
                .bold()
                .font(.largeTitle)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(.green)
        
        
        NavigationView {
            // Displays the workout name and the description
            VStack {
                Text("\(workout.name)")
                    .font(.largeTitle)
                Text("\(workout.desc)")
                
                // Displays all the exercises that are apart of the workout along with the reps and sets
                // Click on an exercise will lead you more details about the exercise such as the muscle it works, and how to perform the exercise.
                List {
                    ForEach(workout.exercises, id: \.self) { exercise in
                        NavigationLink {
                            ClientExerciseDetailView(authManager: _authManager, exercise: exercise)
                        } label: {
                            HStack(spacing:30) {
                                Text("\(exercise.name)")
                                Text("reps: \(exercise.rep)")
                                Text("sets: \(exercise.sets)")
                            }
                        }
                    }
                }
                .listStyle(.grouped)
            }
        }
        
    }
}

#Preview {
    ClientWorkoutDetailView(workout: (Template(id: "123",name: "Template Abs", desc: "template about abs", createdBy: "MEE ", exercises: [ ExerciseGet(name: "Ab crunch", muscle: "Abs", instruction: "Just do it dummy", sets: 3, rep: 12), ExerciseGet(name: "Lower abs", muscle: "abs", instruction: "Legs now", sets: 3, rep: 12)])))
        .environment(AuthManager(isMocked: true, role: "client"))
}
