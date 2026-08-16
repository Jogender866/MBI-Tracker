//
//  LoginView.swift
//  MBITracker
//
//  Created by Jogender Singh on 15/08/26.
//

import SwiftUI
import UIKit
import FirebaseAuth
#if canImport(GoogleSignIn)
import GoogleSignIn
#endif

struct LoginView: View {
    
    @State private var email = ""
    @State private var password = ""
    @State private var emailError = ""
    @State private var passwordError = ""
    @State private var isPasswordVisible = false
    @State private var hasAgreedToPrivacyPolicy = false
    @State private var emailShake: Int = 0
    @State private var passwordShake: Int = 0
    @State private var privacyPolicyShake: Int = 0
    @State private var goToUserDetails = false
    
    private var isEmailValid: Bool {
        let cleanEmail = email.trimmed
        return !cleanEmail.isEmpty && cleanEmail.isValidEmail
    }

    private var isPasswordValid: Bool {
        let cleanPassword = password.trimmingCharacters(in: .whitespacesAndNewlines)
        return !cleanPassword.isEmpty
    }

    private var canLogin: Bool {
        isEmailValid && isPasswordValid && hasAgreedToPrivacyPolicy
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
                            .font(.system(size: 58))
                            .foregroundStyle(.blue)
                        
                        Text("BMI Tracker")
                            .font(.system(size: 32, weight: .bold))
                        
                        Text("Track your health. Understand your BMI.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 40)
                    
                    // MARK: - Login Card
                    
                    VStack(spacing: 18) {
                        
                        Text("Welcome Back")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        // MARK: - Email
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Email")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            VStack(spacing: 6) {
                                
                                HStack {
                                    Image(systemName: "envelope")
                                        .foregroundStyle(.secondary)
                                    
                                    TextField("Enter your email", text: $email)
                                        .keyboardType(.emailAddress)
                                        .textInputAutocapitalization(.never)
                                        .autocorrectionDisabled()
                                        .onChange(of: email) { _, _ in
                                            if email.trimmed.isEmpty {
                                                emailError = ""
                                            } else if !email.trimmed.isValidEmail {
                                                emailError = "Please enter a valid email address."
                                            } else {
                                                emailError = ""
                                            }
                                        }
                                }
                                .padding()
                                .background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .modifier(ShakeEffect(animatableData: CGFloat(emailShake)))
                                
                                if !emailError.isEmpty {
                                    Text(emailError)
                                        .font(.caption)
                                        .foregroundStyle(.red)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                }
                            }                        }
                        
                        // MARK: - Password
                        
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
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .modifier(ShakeEffect(animatableData: CGFloat(passwordShake)))
                            .onChange(of: password) { _, _ in
                                let clean = password.trimmingCharacters(in: .whitespacesAndNewlines)
                                if clean.isEmpty {
                                    passwordError = ""
                                } else {
                                    passwordError = ""
                                }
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
                        
                        // MARK: - Forgot Password
                        
                        NavigationLink {
                            ForgotPasswordView()
                        } label: {
                            Text("Forgot Password?")
                        }
                        .font(.subheadline)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        
                        // MARK: - Privacy Policy Agreement
                        
                        Button {
                            hasAgreedToPrivacyPolicy.toggle()
                        } label: {
                            HStack(alignment: .top, spacing: 10) {
                                
                                Image(
                                    systemName: hasAgreedToPrivacyPolicy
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
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .modifier(ShakeEffect(animatableData: CGFloat(privacyPolicyShake)))
                        }
                        .buttonStyle(.plain)
                        
                        // MARK: - Login Button
                        
                        Button {
                            
                            // Final validation on tap to show messages & feedback
                            let cleanEmail = email.trimmed
                            let cleanPassword = password.trimmingCharacters(in: .whitespacesAndNewlines)

                            var failed = false

                            if cleanEmail.isEmpty {
                                emailError = "Email is required."
                                failed = true
                                withAnimation(.default) { emailShake += 1 }
                            } else if !cleanEmail.isValidEmail {
                                emailError = "Please enter a valid email address."
                                failed = true
                                withAnimation(.default) { emailShake += 1 }
                            } else {
                                emailError = ""
                            }

                            if cleanPassword.isEmpty {
                                passwordError = "Password is required."
                                failed = true
                                withAnimation(.default) { passwordShake += 1 }
                            } else {
                                passwordError = ""
                            }

                            if !hasAgreedToPrivacyPolicy {
                                failed = true
                                withAnimation(.default) { privacyPolicyShake += 1 }
                            }

                            if failed || !canLogin {
                                UINotificationFeedbackGenerator().notificationOccurred(.error)
                                return
                            }

                            UINotificationFeedbackGenerator().notificationOccurred(.success)

                            // Firebase email/password login
                            let loginEmail = email.trimmed
                            let loginPassword = password.trimmingCharacters(in: .whitespacesAndNewlines)

                            Auth.auth().signIn(withEmail: loginEmail, password: loginPassword) { authResult, error in
                                if let error = error as NSError? {
                                    // Map some common Firebase Auth errors to user-friendly messages
                                    let authError = AuthErrorCode(_bridgedNSError: error)
                                    switch authError?.code {
                                    case .invalidEmail:
                                        emailError = "The email address is badly formatted."
                                        withAnimation(.default) { emailShake += 1 }
                                    case .userDisabled:
                                        emailError = "This account has been disabled."
                                    case .userNotFound:
                                        emailError = "No account found with this email."
                                        withAnimation(.default) { emailShake += 1 }
                                    case .wrongPassword:
                                        passwordError = "Incorrect password. Please try again."
                                        withAnimation(.default) { passwordShake += 1 }
                                    case .networkError:
                                        passwordError = "Network error. Please check your connection."
                                    default:
                                        passwordError = "Login failed. Please try again."
                                    }
                                    UINotificationFeedbackGenerator().notificationOccurred(.error)
                                    return
                                }

                                // Clear any previous errors on success
                                emailError = ""
                                passwordError = ""
                                UINotificationFeedbackGenerator().notificationOccurred(.success)

                                // Successful login
                                print("Signed in with email. User:", authResult?.user.uid ?? "unknown")
                                goToUserDetails = true
                                // TODO: Navigate to the next screen after successful login.
                            }
                            
                        } label: {
                            Text("Login")
                                .fontWeight(.semibold)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    canLogin
                                    ? Color.blue
                                    : Color.gray
                                )
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 12)
                                )
                        }
                        .disabled(!canLogin)
                        
                        // MARK: - Divider
                        
                        HStack {
                            Rectangle()
                                .frame(height: 1)
                                .foregroundStyle(.gray.opacity(0.3))
                            
                            Text("OR")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            
                            Rectangle()
                                .frame(height: 1)
                                .foregroundStyle(.gray.opacity(0.3))
                        }
                        
                        // MARK: - Google Login
#if canImport(GoogleSignIn)
                        Button {
                            guard let rootViewController = UIApplication.shared.connectedScenes
                                .compactMap({ $0 as? UIWindowScene })
                                .flatMap({ $0.windows })
                                .first(where: { $0.isKeyWindow })?
                                .rootViewController else {
                                print("Failed to find root view controller to present Google Sign-In.")
                                return
                            }

                            GIDSignIn.sharedInstance.signIn(withPresenting: rootViewController) { result, error in
                                if let error = error {
                                    UINotificationFeedbackGenerator().notificationOccurred(.error)
                                    print("Google Sign-In error: \(error.localizedDescription)")
                                    return
                                }

                                guard let result = result else {
                                    UINotificationFeedbackGenerator().notificationOccurred(.error)
                                    print("Google Sign-In returned no result.")
                                    return
                                }

                                let user = result.user
                                guard let idToken = user.idToken?.tokenString else {
                                    UINotificationFeedbackGenerator().notificationOccurred(.error)
                                    print("Missing ID token from Google user.")
                                    return
                                }

                                let accessToken = user.accessToken.tokenString
                                let credential = GoogleAuthProvider.credential(withIDToken: idToken, accessToken: accessToken)

                                Auth.auth().signIn(with: credential) { authResult, error in
                                    if let error = error {
                                        UINotificationFeedbackGenerator().notificationOccurred(.error)
                                        print("Firebase sign-in with Google failed: \(error.localizedDescription)")
                                        return
                                    }

                                    UINotificationFeedbackGenerator().notificationOccurred(.success)
                                    print("Signed in with Google. User:", authResult?.user.uid ?? "unknown")
                                    goToUserDetails = true
                                    // TODO: Navigate to the next screen after successful login.
                                }
                            }
                        } label: {
                            HStack(spacing: 10) {
                                Image(systemName: "g.circle.fill")
                                    .font(.title3)

                                Text("Continue with Google")
                                    .fontWeight(.medium)
                            }
                            .foregroundStyle(.primary)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                Color(.secondarySystemBackground)
                            )
                            .clipShape(
                                RoundedRectangle(cornerRadius: 12)
                            )
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(
                                        Color.gray.opacity(0.25),
                                        lineWidth: 1
                                    )
                            }
                        }
#else
                        // Fallback when GoogleSignIn module is unavailable
                        Button(action: {}) {
                            HStack(spacing: 10) {
                                Image(systemName: "g.circle")
                                    .font(.title3)
                                Text("Continue with Google (Unavailable)")
                                    .fontWeight(.medium)
                            }
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.gray.opacity(0.25), lineWidth: 1)
                            }
                        }
                        .disabled(true)
#endif
                    }
                    .padding(22)
                    .background(Color(.systemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .shadow(
                        color: .black.opacity(0.06),
                        radius: 10,
                        x: 0,
                        y: 5
                    )
                    
                    // MARK: - Register
                    
                    HStack(spacing: 5) {
                        Text("Don't have an account?")
                            .foregroundStyle(.secondary)
                        
                        NavigationLink {
                                RegisterView()
                            } label: {
                                Text("Create Account")
                                    .fontWeight(.semibold)
                            }
                        .fontWeight(.semibold)
                    }
                    .font(.subheadline)
                    .padding(.bottom, 30)
                }
                .padding(.horizontal, 20)
            }
        }
        .navigationDestination(isPresented: $goToUserDetails) {
            UserDetailsView()
        }
    }
}

// Simple shake effect for invalid inputs
struct ShakeEffect: GeometryEffect {
    var amount: CGFloat = 10
    var shakesPerUnit: CGFloat = 3
    var animatableData: CGFloat

    func effectValue(size: CGSize) -> ProjectionTransform {
        let translation = amount * sin(animatableData * .pi * shakesPerUnit)
        return ProjectionTransform(CGAffineTransform(translationX: translation, y: 0))
    }
}

#Preview {
    LoginView()
}
