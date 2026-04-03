//
//  UserProfileView.swift
//  LearningSwift
//
//  Created by Faron Gottlieb on 2026/03/30.
//
//A basic SwiftUI form showcasing all common fields
import SwiftUI

struct UserProfileView: View {
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var age: String = ""
    @State private var bio: String = ""
    @State private var gender: String = "Male"
    @State private var isSubscribed: Bool = false
    @State private var birthDate: Date = Date()
    @State private var experience: Double = 1
    
    let genderOptins = ["Male","Female","Other"]
    
    func submitForm() {
        print("Name:", name)
        print("Email:", email)
        print("Age:", Int(age) ?? 0)
        print("Bio:", bio)
        print("Gender:", gender)
        print("Subscribed:", isSubscribed)
        print("Birthdate:", birthDate)
        print("Experience:", experience)
    }
    
    var body: some View {
      
        Form{
            Section(header: Text("Basic Details")) {
                TextField("Name", text: $name)
                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                TextField("Age", text: $age)
                    .keyboardType(.numberPad)
            }
            Section(header: Text("Bio")) {
                TextEditor(text: $bio)
                    .frame(height: 100)
            }
            Section(header: Text("Gender")) {
                Picker("Gender", selection: $gender) {
                    ForEach(genderOptins, id: \.self){ genderOption in
                        Text(genderOption)
                    }
                }
            }
            Section {
                Toggle("Subscribe to Newsletter", isOn: $isSubscribed)
            }
            Section(header: Text("Birthdate")) {
                DatePicker("Select Date", selection: $birthDate, displayedComponents: .date)
            }
            Section(header: Text("Experience Level")) {
                VStack {
                    Slider(value: $experience, in: 1...10, step: 1)
                    Text("Level: \(Int(experience))")
                }
            }
            Section {
                Button("Submit") {
                    submitForm()
                }
            }
        }.navigationTitle("Profile Form")
        
        
    }
}

#Preview {
    UserProfileView()
}
