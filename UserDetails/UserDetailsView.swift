//
//  UserDetailsView.swift
//  MBITracker
//
//  Created by Jogender Singh on 15/08/26.
//

import SwiftUI
import FirebaseAuth

struct UserDetailsView: View {
    
    @State private var showBMIResult = false
    @State private var calculatedBMI = 0.0
    @State private var calculatedBMICategory = ""
    
    @State private var weight = ""
    @State private var weightUnit = "KG"

    @State private var height = ""
    @State private var heightUnit = "CM"

    @State private var gender = "Male"

    @State private var weightError = ""
    @State private var heightError = ""
    @State private var showLogoutConfirm = false
    
    @Environment(\.dismiss) private var dismiss
    
    private func logout() {
        do {
            try Auth.auth().signOut()
            // Clear any stored preferences related to user session
            let defaults = UserDefaults.standard
            for key in defaults.dictionaryRepresentation().keys {
                defaults.removeObject(forKey: key)
            }
            defaults.synchronize()
            // Pop back to login by dismissing this flow
            dismiss()
        } catch {
            print("Logout error: \(error.localizedDescription)")
        }
    }
    
    let weightUnits = ["KG", "LBS"]
    let heightUnits = ["CM", "Inches"]
    let genders = ["Male", "Female", "Other"]
    
    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    
                    // MARK: - Header
                    
                    VStack(spacing: 10) {
                        
                        Image(systemName: "person.text.rectangle")
                            .font(.system(size: 54))
                            .foregroundStyle(.blue)
                        
                        Text("User Details")
                            .font(.system(size: 30, weight: .bold))
                        
                        Text("Enter your basic information")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 30)
                    
                    // MARK: - Form
                    
                    VStack(spacing: 20) {
                        
                        // MARK: Weight

                        VStack(alignment: .leading, spacing: 8) {
                            
                            Text("Weight")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            VStack(spacing: 6) {
                                
                                HStack(spacing: 10) {
                                    
                                    TextField(
                                        "Enter weight",
                                        text: $weight
                                    )
                                    .keyboardType(.decimalPad)
                                    .onChange(of: weight) { _, _ in
                                        weightError = ""
                                    }
                                    
                                    Picker(
                                        "Weight Unit",
                                        selection: $weightUnit
                                    ) {
                                        ForEach(weightUnits, id: \.self) { unit in
                                            Text(unit)
                                                .tag(unit)
                                        }
                                    }
                                    .pickerStyle(.menu)
                                }
                                .padding()
                                .background(
                                    Color(.secondarySystemBackground)
                                )
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 12)
                                )
                                
                                if !weightError.isEmpty {
                                    Text(weightError)
                                        .font(.caption)
                                        .foregroundStyle(.red)
                                        .frame(
                                            maxWidth: .infinity,
                                            alignment: .leading
                                        )
                                }
                            }
                        }
                        
                        // MARK: Height

                        VStack(alignment: .leading, spacing: 8) {
                            
                            Text("Height")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            VStack(spacing: 6) {
                                
                                HStack(spacing: 10) {
                                    
                                    TextField(
                                        "Enter height",
                                        text: $height
                                    )
                                    .keyboardType(.decimalPad)
                                    .onChange(of: height) { _, _ in
                                        heightError = ""
                                    }
                                    
                                    Picker(
                                        "Height Unit",
                                        selection: $heightUnit
                                    ) {
                                        ForEach(heightUnits, id: \.self) { unit in
                                            Text(unit)
                                                .tag(unit)
                                        }
                                    }
                                    .pickerStyle(.menu)
                                }
                                .padding()
                                .background(
                                    Color(.secondarySystemBackground)
                                )
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 12)
                                )
                                
                                if !heightError.isEmpty {
                                    Text(heightError)
                                        .font(.caption)
                                        .foregroundStyle(.red)
                                        .frame(
                                            maxWidth: .infinity,
                                            alignment: .leading
                                        )
                                }
                            }
                        }
                        
                        // MARK: Gender
                        
                        VStack(alignment: .leading, spacing: 8) {
                            
                            Text("Gender")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            Picker(
                                "Gender",
                                selection: $gender
                            ) {
                                ForEach(genders, id: \.self) { option in
                                    Text(option)
                                        .tag(option)
                                }
                            }
                            .pickerStyle(.segmented)
                        }
                        
                        // MARK: Continue Button
                        
                        Button {
                            
                            // Reset previous errors
                            weightError = ""
                            heightError = ""
                            
                            let cleanWeight = weight.trimmingCharacters(
                                in: .whitespacesAndNewlines
                            )
                            
                            let cleanHeight = height.trimmingCharacters(
                                in: .whitespacesAndNewlines
                            )
                            
                            // MARK: Weight Validation
                            
                            if cleanWeight.isEmpty {
                                weightError = "Weight is required."
                                return
                            }
                            
                            guard let weightValue = Double(cleanWeight) else {
                                weightError = "Please enter a valid numeric weight."
                                return
                            }
                            
                            if weightValue <= 0 {
                                weightError = "Weight must be greater than zero."
                                return
                            }
                            
                            // MARK: Height Validation
                            
                            if cleanHeight.isEmpty {
                                heightError = "Height is required."
                                return
                            }
                            
                            guard let heightValue = Double(cleanHeight) else {
                                heightError = "Please enter a valid numeric height."
                                return
                            }
                            
                            if heightValue <= 0 {
                                heightError = "Height must be greater than zero."
                                return
                            }
                            
                            // MARK: BMI Calculation

                            var weightInKg = weightValue
                            var heightInMeters = heightValue

                            // Convert LBS to KG
                            if weightUnit == "LBS" {
                                weightInKg = weightValue * 0.45359237
                            }

                            // Convert CM to Meters
                            if heightUnit == "CM" {
                                heightInMeters = heightValue / 100
                            }

                            // Convert Inches to Meters
                            if heightUnit == "Inches" {
                                heightInMeters = heightValue * 0.0254
                            }

                            // BMI Formula
                            let bmi = weightInKg / (heightInMeters * heightInMeters)

                            // BMI Category
                            let bmiCategory: String

                            if bmi < 18.5 {
                                bmiCategory = "Underweight"
                            } else if bmi < 25 {
                                bmiCategory = "Normal weight"
                            } else if bmi < 30 {
                                bmiCategory = "Overweight"
                            } else {
                                bmiCategory = "Obese"
                            }

                            // Pass BMI data to Result Screen
                            calculatedBMI = bmi
                            calculatedBMICategory = bmiCategory
                            showBMIResult = true

                            // Debug Output
                            print("Weight in KG: \(weightInKg)")
                            print("Height in Meters: \(heightInMeters)")
                            print("BMI: \(bmi)")
                            print("BMI Category: \(bmiCategory)")
                        } label: {
                            Text("Continue")
                                .fontWeight(.semibold)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 12)
                                )
                        }
                    }
                    .padding(22)
                    .background(Color(.systemBackground))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 20)
                    )
                    .shadow(
                        color: .black.opacity(0.06),
                        radius: 10,
                        x: 0,
                        y: 5
                    )
                    
                    Spacer(minLength: 20)
                }
                .padding(.horizontal, 20)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showLogoutConfirm = true
                } label: {
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                }
                .accessibilityLabel("Log out")
            }
        }
        .alert("Log Out", isPresented: $showLogoutConfirm) {
            Button("Cancel", role: .cancel) {}
            Button("Log Out", role: .destructive) {
                logout()
            }
        } message: {
            Text("Are you sure you want to log out?")
        }
        .navigationDestination(isPresented: $showBMIResult) {

            BMIResultView(

                bmiValue: calculatedBMI,

                bmiCategory: calculatedBMICategory

            )

        }
    }
}

#Preview {
    NavigationStack {
        UserDetailsView()
    }
}
