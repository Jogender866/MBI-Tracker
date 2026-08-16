//
//  ForgotPasswordView.swift
//  MBITracker
//
//  Created by Jogender Singh on 15/08/26.
//

import SwiftUI
import FirebaseAuth

struct ForgotPasswordView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var email = ""
    @State private var emailError = ""
    @State private var showAlert = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var didSendEmail = false
    
    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    
                    // MARK: - Header
                    
                    VStack(spacing: 10) {
                        
                        Image(systemName: "lock.rotation")
                            .font(.system(size: 54))
                            .foregroundStyle(.blue)
                        
                        Text("Forgot Password?")
                            .font(.system(size: 30, weight: .bold))
                        
                        Text("Enter your email address to reset your password.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 40)
                    
                    // MARK: - Form
                    
                    VStack(spacing: 18) {
                        
                        // MARK: Email
                        
                        VStack(alignment: .leading, spacing: 8) {
                            
                            Text("Email")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            VStack(spacing: 6) {
                                
                                HStack {
                                    
                                    Image(systemName: "envelope")
                                        .foregroundStyle(.secondary)
                                    
                                    TextField(
                                        "Enter your email",
                                        text: $email
                                    )
                                    .keyboardType(.emailAddress)
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled()
                                    .onChange(of: email) { _, _ in
                                        emailError = ""
                                    }
                                }
                                .padding()
                                .background(
                                    Color(.secondarySystemBackground)
                                )
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 12)
                                )
                                
                                if !emailError.isEmpty {
                                    Text(emailError)
                                        .font(.caption)
                                        .foregroundStyle(.red)
                                        .frame(
                                            maxWidth: .infinity,
                                            alignment: .leading
                                        )
                                }
                            }
                        }
                        
                        // MARK: Reset Password Button
                        
                        Button {
                            
                            let cleanEmail = email.trimmed
                            
                            // Reset previous error
                            emailError = ""
                            
                            // MARK: Email Validation
                            
                            if cleanEmail.isEmpty {
                                emailError = "Email is required."
                                return
                            }
                            
                            if !cleanEmail.isValidEmail {
                                emailError = "Please enter a valid email address."
                                return
                            }
                            
                            // Email validation passed.
                            Auth.auth().sendPasswordReset(withEmail: cleanEmail) { error in
                                if let error = error as NSError? {
                                    let authError = AuthErrorCode(_bridgedNSError: error)
                                    switch authError?.code {
                                    case .invalidEmail:
                                        emailError = "Please enter a valid email address."
                                    case .userNotFound:
                                        emailError = "No account found with this email."
                                    case .tooManyRequests:
                                        alertTitle = "Too Many Requests"
                                        alertMessage = "You've made too many requests. Please try again later."
                                        showAlert = true
                                    case .networkError:
                                        alertTitle = "Network Error"
                                        alertMessage = "Please check your internet connection and try again."
                                        showAlert = true
                                    default:
                                        alertTitle = "Error"
                                        alertMessage = error.localizedDescription
                                        showAlert = true
                                    }
                                } else {
                                    alertTitle = "Email Sent"
                                    alertMessage = "If an account exists for \(cleanEmail), you'll receive a password reset email shortly."
                                    showAlert = true
                                    didSendEmail = true
                                }
                            }
                        } label: {
                            Text("Reset Password")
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
                    
                    /**
                    // MARK: - Back to Login
                    
                    Button {
                        dismiss()
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: "chevron.left")
                            
                            Text("Back to Login")
                        }
                        .font(.subheadline)
                        .fontWeight(.medium)
                    }
                    .padding(.bottom, 30)
                    */
                }
                .padding(.horizontal, 20)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .alert(alertTitle, isPresented: $showAlert) {
            Button("OK", role: .cancel) {
                if didSendEmail {
                    dismiss()
                    didSendEmail = false
                }
            }
        } message: {
            Text(alertMessage)
        }
    }
}

#Preview {
    NavigationStack {
        ForgotPasswordView()
    }
}
