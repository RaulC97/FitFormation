//
//  ClientExerciseDetailView.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/8/24.
//

import SwiftUI

struct ClientExerciseDetailView: View {
    @Environment(AuthManager.self) var authManager
    @State var exercise: ExerciseGet
    
    var body: some View {
        VStack{
            Text("Exercise Detail")
                .padding()
                .foregroundStyle(.white)
                .bold()
                .font(.largeTitle)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(.green)
        
        // Gives the name of the exercise, the instructions on how
        // how to perform the exercise, the number of sets and reps
        // for the exercise
        VStack {
            Text("\(exercise.name)")
                .font(.title)
                .fontWeight(.bold)
                .padding()
            
            Divider()
            
            Text("Target Muscle: \(exercise.muscle)")
                .font(.headline)
                .padding(.bottom, 5)
            
            Text("Instructions: \(exercise.instruction)")
                .font(.body)
                .padding(.bottom, 5)
            
            Text("Sets: \(exercise.sets)")
                .font(.body)
            
            Text("Reps: \(exercise.rep)")
                .font(.body)
        }
        .padding()
        Spacer()
    }
    
}

#Preview {
    ClientExerciseDetailView(exercise: ExerciseGet(name: "Ab crunch", muscle: "Abs", instruction: "Just do it dummy", sets: 3, rep: 12))
        .environment(AuthManager(isMocked: true,role:"client"))
}
