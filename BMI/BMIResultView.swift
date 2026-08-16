//
//  BMIResultView.swift
//  MBITracker
//
//  Created by Jogender Singh on 15/08/26.
//

import SwiftUI
import FirebaseAuth

struct BMIResultView: View {
    
    let bmiValue: Double
    let bmiCategory: String
    
    @Environment(\.dismiss) private var dismiss
    
    private func logout() {
        do {
            try Auth.auth().signOut()
            let defaults = UserDefaults.standard
            for key in defaults.dictionaryRepresentation().keys {
                defaults.removeObject(forKey: key)
            }
            defaults.synchronize()
            dismiss()
        } catch {
            print("Logout error: \(error.localizedDescription)")
        }
    }
    
    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    
                    // MARK: - Header
                    
                    VStack(spacing: 10) {
                        
                        Image(systemName: "heart.text.square.fill")
                            .font(.system(size: 54))
                            .foregroundStyle(.blue)
                        
                        Text("Your BMI Result")
                            .font(.system(size: 30, weight: .bold))
                        
                        Text("Based on your entered weight and height")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 30)
                    
                    // MARK: - BMI Result Card
                    
                    VStack(spacing: 18) {
                        
                        Text("BMI")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                        
                        Text(String(format: "%.2f", bmiValue))
                            .font(.system(size: 58, weight: .bold))
                            .foregroundStyle(.blue)
                        
                        Divider()
                        
                        Text("Category")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                        
                        Text(bmiCategory)
                            .font(.title2)
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(30)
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
                    
                    // MARK: - BMI Categories
                    
                    VStack(alignment: .leading, spacing: 14) {
                        
                        Text("BMI Categories")
                            .font(.headline)
                        
                        BMICategoryRow(
                            title: "Underweight",
                            range: "Below 18.5"
                        )
                        
                        BMICategoryRow(
                            title: "Normal Weight",
                            range: "18.5 – 24.9"
                        )
                        
                        BMICategoryRow(
                            title: "Overweight",
                            range: "25.0 – 29.9"
                        )
                        
                        BMICategoryRow(
                            title: "Obese",
                            range: "30.0 and above"
                        )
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
                    logout()
                } label: {
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                }
                .accessibilityLabel("Log out")
            }
        }
    }
}

// MARK: - BMI Category Row

struct BMICategoryRow: View {
    
    let title: String
    let range: String
    
    var body: some View {
        HStack {
            Text(title)
                .fontWeight(.medium)
            
            Spacer()
            
            Text(range)
                .foregroundStyle(.secondary)
        }
        .font(.subheadline)
    }
}

#Preview {
    NavigationStack {
        BMIResultView(
            bmiValue: 22.86,
            bmiCategory: "Normal weight"
        )
    }
}
