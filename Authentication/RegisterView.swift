//
//  RegisterView.swift
//  MBITracker
//
//  Created by Jogender Singh on 15/08/26.
//

import SwiftUI
import FirebaseAuth

struct RegisterView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    
    @State private var emailError = ""
    @State private var passwordError = ""
    @State private var confirmPasswordError = ""
    
    @State private var isPasswordVisible = false
    @State private var isConfirmPasswordVisible = false
    @State private var hasAgreedToPrivacyPolicy = false
    
    @State private var showAlert = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    
    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    
                    // MARK: - Header
                    
                    VStack(spacing: 10) {
                        
                        Image(systemName: "person.badge.plus")
                            .font(.system(size: 54))
                            .foregroundStyle(.blue)
                        
                        Text("Create Account")
                            .font(.system(size: 30, weight: .bold))
                        
                        Text("Create your account to get started.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 30)
                    
                    // MARK: - Account Form
                    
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
                        
                        // MARK: Password
                        
                        VStack(alignment: .leading, spacing: 8) {
                            
                            Text("Password")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            VStack(spacing: 6) {
                                
                                HStack {
                                    
                                    Image(systemName: "lock")
                                        .foregroundStyle(.secondary)
                                    
                                    if isPasswordVisible {
                                        TextField(
                                            "Enter your password",
                                            text: $password
                                        )
                                    } else {
                                        SecureField(
                                            "Enter your password",
                                            text: $password
                                        )
                                    }
                                    
                                    Button {
                                        withAnimation(.easeInOut(duration: 0.15)) {
                                            isPasswordVisible.toggle()
                                        }
                                    } label: {
                                        Image(
                                            systemName: isPasswordVisible
                                            ? "eye.fill"
                                            : "eye.slash.fill"
                                        )
                                        .foregroundStyle(
                                            isPasswordVisible
                                            ? .blue
                                            : .secondary
                                        )
                                    }
                                    .buttonStyle(.plain)
                                }
                                .padding()
                                .background(
                                    Color(.secondarySystemBackground)
                                )
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 12)
                                )
                                .onChange(of: password) { _, _ in
                                    passwordError = ""
                                }
                                
                                if !passwordError.isEmpty {
                                    Text(passwordError)
                                        .font(.caption)
                                        .foregroundStyle(.red)
                                        .frame(
                                            maxWidth: .infinity,
                                            alignment: .leading
                                        )
                                }
                            }
                        }
                        
                        // MARK: Confirm Password
                        
                        VStack(alignment: .leading, spacing: 8) {
                            
                            Text("Confirm Password")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            VStack(spacing: 6) {
                                
                                HStack {
                                    
                                    Image(systemName: "lock")
                                        .foregroundStyle(.secondary)
                                    
                                    if isConfirmPasswordVisible {
                                        TextField(
                                            "Confirm your password",
                                            text: $confirmPassword
                                        )
                                    } else {
                                        SecureField(
                                            "Confirm your password",
                                            text: $confirmPassword
                                        )
                                    }
                                    
                                    Button {
                                        withAnimation(.easeInOut(duration: 0.15)) {
                                            isConfirmPasswordVisible.toggle()
                                        }
                                    } label: {
                                        Image(
                                            systemName: isConfirmPasswordVisible
                                            ? "eye.fill"
                                            : "eye.slash.fill"
                                        )
                                        .foregroundStyle(
                                            isConfirmPasswordVisible
                                            ? .blue
                                            : .secondary
                                        )
                                    }
                                    .buttonStyle(.plain)
                                }
                                .padding()
                                .background(
                                    Color(.secondarySystemBackground)
                                )
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 12)
                                )
                                .onChange(of: confirmPassword) { _, _ in
                                    confirmPasswordError = ""
                                }
                                
                                if !confirmPasswordError.isEmpty {
                                    Text(confirmPasswordError)
                                        .font(.caption)
                                        .foregroundStyle(.red)
                                        .frame(
                                            maxWidth: .infinity,
                                            alignment: .leading
                                        )
                                }
                            }
                        }
                        
                        // MARK: Privacy Policy
                        
                        Button {
                            hasAgreedToPrivacyPolicy.toggle()
                        } label: {
                            HStack(alignment: .top, spacing: 10) {
                                
                                Image(
                                    systemName:
                                        hasAgreedToPrivacyPolicy
                                        ? "checkmark.square.fill"
                                        : "square"
                                )
                                .font(.title3)
                                .foregroundStyle(
                                    hasAgreedToPrivacyPolicy
                                    ? .blue
                                    : .secondary
                                )
                                
                                Text("I have read and agreed on ")
                                    .foregroundStyle(.secondary)
                                +
                                Text("Privacy Policy")
                                    .foregroundStyle(.blue)
                                    .fontWeight(.medium)
                            }
                            .font(.subheadline)
                            .frame(
                                maxWidth: .infinity,
                                alignment: .leading
                            )
                        }
                        .buttonStyle(.plain)
                        
                        // MARK: Create Account Button
                        
                        Button {
                            
                            let cleanEmail = email.trimmed
                            
                            let cleanPassword = password.trimmingCharacters(
                                in: .whitespacesAndNewlines
                            )
                            
                            let cleanConfirmPassword = confirmPassword.trimmingCharacters(
                                in: .whitespacesAndNewlines
                            )
                            
                            // Reset previous errors
                            emailError = ""
                            passwordError = ""
                            confirmPasswordError = ""
                            
                            // MARK: Email Validation
                            
                            if cleanEmail.isEmpty {
                                emailError = "Email is required."
                                return
                            }
                            
                            if !cleanEmail.isValidEmail {
                                emailError = "Please enter a valid email address."
                                return
                            }
                            
                            // MARK: Password Validation
                            
                            if cleanPassword.isEmpty {
                                passwordError = "Password is required."
                                return
                            }
                            
                            // MARK: Confirm Password Validation
                            
                            if cleanConfirmPassword.isEmpty {
                                confirmPasswordError = "Please confirm your password."
                                return
                            }
                            
                            if cleanPassword != cleanConfirmPassword {
                                confirmPasswordError = "Passwords do not match."
                                return
                            }
                            
                            // All local validation passed.
                            Auth.auth().createUser(withEmail: cleanEmail, password: cleanPassword) { authResult, error in
                                if let error = error as NSError? {
                                    let authError = AuthErrorCode(_bridgedNSError: error)
                                    switch authError?.code {
                                    case .emailAlreadyInUse:
                                        emailError = "An account already exists for this email."
                                    case .invalidEmail:
                                        emailError = "The email address is badly formatted."
                                    case .weakPassword:
                                        passwordError = "Your password is too weak. Try a stronger one."
                                    case .networkError:
                                        alertTitle = "Network Error"
                                        alertMessage = "Please check your internet connection and try again."
                                        showAlert = true
                                    default:
                                        alertTitle = "Registration Failed"
                                        alertMessage = error.localizedDescription
                                        showAlert = true
                                    }
                                    return
                                }
                                // Success: clear field errors
                                emailError = ""
                                passwordError = ""
                                confirmPasswordError = ""
                                print("Account created. User:", authResult?.user.uid ?? "unknown")
                                // Let AppRootView's auth listener route to UserDetailsView
                                dismiss()
                            }
                        } label: {
                            Text("Create Account")
                                .fontWeight(.semibold)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    hasAgreedToPrivacyPolicy
                                    ? Color.blue
                                    : Color.gray
                                )
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 12)
                                )
                        }
                        .disabled(!hasAgreedToPrivacyPolicy)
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
                    
                    // MARK: Back to Login
                    /**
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
            Button("OK", role: .cancel) {}
        } message: {
            Text(alertMessage)
        }
    }
}

#Preview {
    NavigationStack {
        RegisterView()
    }
}
