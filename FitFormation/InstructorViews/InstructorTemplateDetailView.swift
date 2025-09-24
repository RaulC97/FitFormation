//
//  InstructorTemplateDetailView.swift
//  FitFormation
//
//  Created by Raul Chavez on 12/7/24.
//

import SwiftUI

struct InstructorTemplateDetailView: View {
    @Environment(AuthManager.self) var authManager
    
    @Binding var instructorUser: InstructorManager
    
    @State var template: Template
    
    var body: some View {
        
        // Displays the details of the template
        VStack {
            Text("Template Details")
                .padding()
                .foregroundStyle(.white)
                .bold()
                .font(.largeTitle)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(.orange)
        
        // Clicking on the exercise name will lead to more details about the exercise
        NavigationView {
            VStack {
                Text(template.name)
                    .font(.largeTitle)
                Text(template.desc)
                    .font(.title2)
                
                List(template.exercises, id: \.self) { exercise in
                    NavigationLink(destination: ExerciseDetailView(instructorUser: $instructorUser ,exercise: exercise, templateId: template.id)) {
                        HStack(spacing: 30) {
                            Text(exercise.name)
                            Text("sets: \(exercise.sets)")
                            Text("reps: \(exercise.rep)")
                        }
                    }
                }
                .listStyle(.grouped)
            }
        }
    }
}

struct ExerciseDetailView: View {
    @Binding var instructorUser: InstructorManager
    @State var exercise: ExerciseGet
    var templateId: String
    
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        VStack {
            Text("Exercise Detail")
                .padding()
                .foregroundStyle(.white)
                .bold()
                .font(.largeTitle)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(.orange)
        VStack {
            Text(exercise.name)
                .font(.largeTitle)
                .padding()

            Text(exercise.instruction)
                .font(.body)
                .padding()

            HStack {
                Text("Sets: ")
                TextField("Sets", value: $exercise.sets, formatter: NumberFormatter())
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.center)
                    .frame(width: 50)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .onChange(of: exercise.sets) { _, newValue in
                        if newValue > 6 {
                            exercise.sets = 6
                        }
                    }
                Stepper(value: $exercise.sets, in: 1...20) {
                }
                Spacer()
            }
            .padding()

            HStack {
                Text("Reps: \(exercise.rep)")
                Stepper(value: $exercise.rep, in: 1...50) {
                    Text("Change Reps")
                }
            }
            .padding()
            
            HStack {
                Button("Update exercise") {
                    // Action for updating exercise
                    instructorUser.updateTemplate(templateId: templateId, exercise: exercise)
                    presentationMode.wrappedValue.dismiss()
                }
                .frame(width: 150,height: 50)
                .background(Color.orange)
                .foregroundColor(.white)
                .cornerRadius(30)
                

            }
            .padding()
            Spacer()
        }
        .padding()
    }
}

#Preview {
    InstructorTemplateDetailView(instructorUser: .constant(InstructorManager(isMocked: true)), template: (Template(id: "123",name: "Template Abs", desc: "template about abs", createdBy: "MEE ", exercises: [ ExerciseGet(name: "Ab crunch", muscle: "Abs", instruction: "Just do it dummy", sets: 3, rep: 12), ExerciseGet(name: "Lower abs", muscle: "abs", instruction: "Legs now", sets: 3, rep: 12)])))
        .environment(AuthManager(isMocked: true,role: "instructor"))
}
